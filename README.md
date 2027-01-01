# StockMaster WMS (Role Gudang — Toko & Gudang Elektronik)

Aplikasi mobile **Warehouse Management System (WMS)** khusus **Role Gudang** bertema **Toko & Gudang Elektronik**, dibangun dengan arsitektur **Offline-First** menggunakan **Flutter + GetX**, **Isar** (basis data lokal perangkat), dan **Supabase** (PostgreSQL, Auth, & Storage).

> Proyek ini merupakan implementasi ulang independen untuk keperluan demo Laporan Magang / KPI dengan identitas, aset visual, skema basis data, dan data contoh yang sepenuhnya terpisah dari sistem perusahaan.

---

## Fitur Utama

- **Beranda & Pemantauan Langsung**
  - KPI real-time (`SKU AKTIF`, `PACKING`, `PR AKTIF`), statistik `Tugas WMS`, daftar `Peringatan Stok Rendah`, indikator jaringan online/offline otomatis, dan notifikasi lonceng tersinkron di semua tab induk.
- **Scan Barcode Cepat (Ad-Hoc) & Kamera**
  - Pemindaian barcode langsung menggunakan `mobile_scanner` dengan kontrol senter (*torch*). Barcode dikenali langsung membuka `DetailProdukView`.
- **Persediaan & Master Data**
  - **Stok Produk:** CRUD produk elektronik, pemetaan gudang, foto produk (kamera/galeri → `product-images`), *Delete Guard* (tidak dapat dihapus saat stok > 0), **Tong Sampah Produk** (*soft-delete* `deleted_at` & pulihkan), serta penyesuaian stok manual via RPC idempoten.
  - **Rak & Lokasi** dan **Kategori (`Barang` / `Jasa`):** CRUD dengan *Delete Guard* dan *soft-delete* di belakang layar.
  - **Kelola Gudang** & **Daftar Pemasok:** mode *Read-Only* khusus Role Gudang (tanpa kontak privat pemasok), lengkap tombol ajukan restok ke Siklus Pembelian.
  - **Stok Opname:** konfigurasi tanggal dengan DatePicker kalender, sesi hitung fisik real-time, kunci anti *double-submit* (`isSubmitting`) & guard status `selesai`, serta berita acara tanpa nominal Rupiah.
  - **Laporan & Kartu Stok:** tab `Umur Persediaan` (`Stok Mengendap > 90 Hari` dari `stock_batches`), tab `Pergerakan Barang`, dan detail kronologis `Kartu Stok` dari `inventory_logs`.
- **Aktivitas Gudang**
  - **Siklus Penjualan (4 Tahap):** Faktur (`menunggu_packing`) → Packing + Pecah Koli (`sudah_dipacking`) → Surat Jalan / DO + potong stok `keluar_sj` (`dalam_pengiriman`) → *Proof of Delivery* / POD wajib foto kamera (`pod-evidences`, `dikonfirmasi_pod` → faktur `selesai`).
  - **Siklus Pembelian:** Buat PR (DatePicker + pencarian produk) → Guard PR menunggu persetujuan PO → Penerimaan Barang / GRN (`masuk_grn` + catat `stock_batches`) → Koreksi Qty opsional (`grn_corrections` + `koreksi_grn`).
- **Tugas WMS & Notifikasi**
  - Eksekusi tugas `Penyimpanan (PUT)` dan `Transfer (TRF)` lintas rak/gudang dengan validasi barcode read-only dan mutasi berpasangan (`transfer_keluar` / `transfer_masuk`).
  - Pusat notifikasi berfilter (`Semua`, `Belum Dibaca`, `Peringatan / Alert`, `Logistik`, `Tugas WMS`) dengan sinkronisasi status `is_read`.
- **Profil & Sinkronisasi Offline**
  - Identitas petugas dari `warehouse_officers`, unggah foto profil (`avatars`), ubah profil & kata sandi (indikator kekuatan + 4 syarat keamanan), serta monitor status koneksi dan antrean outbox `SyncQueueLocal`.

---

## Arsitektur & Teknologi

| Lapisan | Teknologi / Paket |
| :--- | :--- |
| Framework & State | Flutter (Dart `^3.10.1`), GetX (`^4.7.3`) |
| Database Lokal (Offline) | `isar_community` (`^3.4.1`), `path_provider` (`^2.1.6`) |
| Backend Cloud | `supabase_flutter` (`^2.18.6`) — PostgreSQL (25 tabel, 1 view, 1 RPC), Auth, Storage (3 bucket) |
| Jaringan & Sinkronisasi | `connectivity_plus` (`^7.3.2`) + DNS reachability check, `uuid` (`^4.7.0`) |
| Kamera & Media | `mobile_scanner` (`5.2.3`), `image_picker` (`^1.1.2`), `permission_handler` (`^11.0.1`) |
| Pengujian & Lint | `flutter_test`, `flutter_lints` (`^6.0.0`), `dart analyze` |

### Prinsip Offline-First & Keamanan Role Gudang

- **Outbox FIFO (`SyncQueueLocal`):** setiap mutasi selalu ditulis ke Isar lokal lebih dulu. Saat online & sesi JWT aktif, data langsung dikirim ke Supabase (`0` antrean). Saat offline atau koneksi terputus, mutasi ditampung di `SyncQueueLocal` dan otomatis terkirim begitu internet kembali.
- **Idempotensi Mutasi Stok:** RPC PostgreSQL `public.apply_stock_mutation` menerima `p_log_id` UUID dari client sehingga retry sinkronisasi tidak menggandakan mutasi saldo.
- **RBAC Role Gudang & RLS:** seluruh 25 tabel mengaktifkan *Row Level Security* (`TO authenticated`). Query produk wajib melalui view `public.v_products_gudang` (`WITH (security_invoker = true)`) yang menyembunyikan kolom `harga_beli` dan `harga_jual`, dan UI Role Gudang bebas dari tampilan Rupiah.
- **Soft-Delete & Integritas Referensial:** `warehouses`, `racks`, `categories`, dan `products` memakai `deleted_at` dengan FK `ON DELETE RESTRICT` serta *Delete Guard*. Satuan barang dikunci melalui constraint `CHECK` (`Unit`, `Pcs`, `Set`, `Pack`, `Box`, `Dus`, `Roll`, `Meter`).

---

## Struktur Folder Utama

```text
lib/app/
├── data/
│   ├── local/
│   │   ├── isar_service.dart
│   │   └── collections/          # 25 koleksi Isar (20 sync + 5 lokal)
│   ├── remote/supabase_service.dart
│   ├── repositories/             # auth, master, product, sales, purchase, wms_task, notification, persediaan_ops
│   └── sync/sync_engine.dart     # Auto online/offline, direct push, outbox FIFO, delta pull, auto-upload media
├── modules/
│   ├── auth/                     # splash, login, forgot_password
│   ├── home/                     # beranda & tugas_wms
│   ├── aktivitas/                # siklus_penjualan & siklus_pembelian
│   ├── persediaan/               # stok_produk, stok_opname, rak, kategori, gudang, pemasok, laporan_stok
│   ├── notifikasi/
│   ├── profil/                   # profil & sinkronisasi offline
│   ├── scanner/
│   └── theme/
├── routes/
└── widgets/

supabase/
├── schema.sql                    # 25 tabel, view v_products_gudang, RPC apply_stock_mutation, RLS
├── seed_demo.sql                 # Data demo Elektronik idempoten
└── env.json                      # Kredensial lokal (DI-IGNORE oleh Git, jangan di-commit)

docs/
├── bahan_laporan_bab_1_4.md      # Audit final bahan Laporan Magang / KPI (Bab 1–4)
└── checklist_verifikasi_db.md    # Panduan pengujian manual Isar & Supabase
```

---

## Cara Menjalankan Project

### 1. Siapkan Supabase
1. Buat project baru di Supabase, lalu jalankan [supabase/schema.sql](supabase/schema.sql) dan [supabase/seed_demo.sql](supabase/seed_demo.sql) di **SQL Editor**.
2. Buat 3 bucket di **Supabase Storage**: `product-images`, `avatars`, dan `pod-evidences` (atur policy akses sesuai kebutuhan demo).
3. Buat akun di **Authentication → Users**, lalu tautkan UUID user tersebut ke kolom `auth_user_id` pada tabel `public.warehouse_officers`.

### 2. Konfigurasi File `supabase/env.json`
Buat file `supabase/env.json` secara lokal *(sudah terdaftar di `.gitignore`)*:

```json
{
  "SUPABASE_URL": "https://<project-ref>.supabase.co",
  "SUPABASE_ANON_KEY": "<your-supabase-publishable-or-anon-key>"
}
```

### 3. Install Dependensi & Jalankan
```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # bila mengubah skema Isar
flutter run --dart-define-from-file=supabase/env.json
```
> Konfigurasi F5 / Run VS Code sudah menyertakan `--dart-define-from-file=supabase/env.json` di `.vscode/launch.json`.

---

## Analisis Statis & Pengujian

```powershell
# Analisis statis
dart --suppress-analytics analyze

# Unit & Widget Test (lokal, tidak mengubah data Supabase live)
flutter test --no-pub
```

Hasil verifikasi terakhir:
- `dart --suppress-analytics analyze`: `0` error, `0` warning (`63` info `constant_identifier_names` di `app_routes.dart` & `app_pages.dart`).
- `flutter test --no-pub`: `5/5` lulus (`4` unit test helper gambar/storage + `1` widget smoke test 16 alur UI).

---

## Keterbatasan Saat Ini

- Alur **Lupa Kata Sandi** (`resetPasswordForEmail` / `verifyOTP`) masih mode demo UI (memerlukan konfigurasi SMTP di Supabase Auth).
- **Auto-login di Splash** belum memeriksa sesi `AuthSessionLocal`; pengguna selalu diarahkan ke layar Login saat aplikasi dibuka ulang.
- Ubah email pada menu **Perbarui Profil** baru memperbarui `public.warehouse_officers.email` (belum memanggil `auth.updateUser`), dan verifikasi kata sandi lama sebelum ganti sandi belum dijalankan di server.
- Lampiran file pada PR, cetak PDF/label thermal/resi, ekspor laporan, serta tambah satuan custom masih berupa placeholder demo UI.
- Kebijakan RLS operasional masih menggunakan aturan dasar `TO authenticated USING (true)` dan dapat diperketat per `warehouse_id` / klaim role untuk produksi.
