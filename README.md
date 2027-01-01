# 📦 StockMaster WMS — Mobile Warehouse App

![Flutter](https://img.shields.io/badge/Flutter-3.10+-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![GetX](https://img.shields.io/badge/State-GetX-8A2BE2?style=for-the-badge)
![Isar](https://img.shields.io/badge/Local_DB-Isar_Offline--First-00C853?style=for-the-badge)
![Supabase](https://img.shields.io/badge/Backend-Supabase_PostgreSQL-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)

Aplikasi mobile **Warehouse Management System (WMS)** yang dirancang khusus untuk **Role Gudang** (studi kasus *Toko & Gudang Elektronik*). Dibangun dengan arsitektur **Offline-First** menggunakan **Flutter + GetX**, **Isar** sebagai penyimpanan lokal, dan **Supabase** (*PostgreSQL, Auth, & Storage*) di sisi *cloud*.

**Sinyal gudang hilang-timbul? Santai, operasional tetap jalan.** Semua transaksi tercatat instan di perangkat dan otomatis sinkron begitu internet kembali—tanpa drama stok dobel.

> [!NOTE]
> **Independensi & Kerahasiaan Data (NDA)**
> Proyek ini merupakan implementasi ulang independen untuk keperluan demo Laporan Kerja Praktik Industri (KPI). Seluruh identitas usaha, aset visual, skema basis data, serta data simulasi elektronik sepenuhnya terpisah dari sistem internal perusahaan mitra.

---

## ✨ Kenapa Arsitektur Ini Dibangun Begini?

- 📡 **True Offline-First (Anti Macet di Area Rak):** Setiap aksi tulis masuk ke **Isar DB** lebih dulu. Kalau jaringan putus, mutasi antre rapi di `SyncQueueLocal` (*Outbox FIFO*) dan langsung ter-*flush* otomatis saat koneksi pulih.
- 🛡️ **Anti Stok Dobel (Idempotent RPC):** Mutasi stok diproses via *Stored Procedure* PostgreSQL `public.apply_stock_mutation` dengan UUID `p_log_id` dari klien. *Retry* jaringan atau klik tombol dua kali tidak akan bikin saldo kepotong ganda.
- 🔒 **RBAC Ketat & Bebas Nominal Harga:** Role Gudang fokus ke fisik barang, bukan finansial. Seluruh 25 tabel dilindungi **Row Level Security (RLS)**, dan data produk ditarik khusus lewat *view* `public.v_products_gudang` yang menyembunyikan `harga_beli` & `harga_jual`.
- ♻️ **Soft-Delete + Delete Guard:** Data master (`warehouses`, `racks`, `categories`, `products`) memakai `deleted_at` dan proteksi relasi (`ON DELETE RESTRICT`). Barang dengan stok `> 0` terkunci dari penghapusan agar jejak audit tetap utuh.

---

## 🚀 Fitur Utama

### 📊 Beranda & Monitoring Real-Time
- Kartu KPI langsung (`SKU AKTIF`, `PACKING`, `PR AKTIF`), ringkasan progres `Tugas WMS`, dan daftar `Peringatan Stok Rendah`.
- Indikator status koneksi **Online/Offline** otomatis + lencana lonceng notifikasi yang reaktif di seluruh tab utama.

### 📷 Scan Barcode Sat-Set (Ad-Hoc)
- Pemindaian barcode cepat berbasis `mobile_scanner` lengkap dengan kontrol lampu senter (*torch*).
- Barcode yang terbaca langsung mengarahkan petugas ke halaman `DetailProdukView` tanpa perlu cari manual.

### 📦 Persediaan & Master Data
- **Stok Produk:** CRUD katalog elektronik, pemetaan gudang, unggah foto produk (kamera/galeri → bucket `product-images`), *Delete Guard*, **Tong Sampah Produk** (*restore* arsip `deleted_at`), dan penyesuaian stok manual via RPC idempoten.
- **Rak & Kategori (`Barang` / `Jasa`):** Kelola lokasi penyimpanan dan kategori dengan *Delete Guard* serta *soft-delete*.
- **Gudang & Pemasok (*Read-Only*):** Akses lihat khusus Role Gudang tanpa mengekspos kontak privat pemasok, lengkap dengan pintasan ajukan restok ke Siklus Pembelian.
- **Stok Opname:** Pemilihan tanggal via kalender, sesi hitung fisik *real-time*, penguncian anti *double-submit* (`isSubmitting`) + *guard* status `selesai`, serta berita acara bersih tanpa nominal Rupiah.
- **Laporan & Kartu Stok:** Pantau **Umur Persediaan** (`Stok Mengendap > 90 Hari` dari `stock_batches`), **Pergerakan Barang**, hingga riwayat kronologis **Kartu Stok** (`inventory_logs`).

### 🔄 Aktivitas Gudang (End-to-End)
- **Siklus Penjualan (4 Tahap):**
  `Faktur (menunggu_packing)` ➡️ `Packing & Pecah Koli (sudah_dipacking)` ➡️ `Surat Jalan / DO + Potong Stok keluar_sj (dalam_pengiriman)` ➡️ `Proof of Delivery / POD Wajib Foto Kamera (pod-evidences → selesai)`.
- **Siklus Pembelian:**
  `Buat PR (DatePicker + Cari Produk)` ➡️ `Guard Menunggu Persetujuan PO` ➡️ `Penerimaan Barang / GRN (masuk_grn + catat stock_batches)` ➡️ `Koreksi Qty Opsional (grn_corrections + koreksi_grn)`.

### 📋 Tugas WMS, Notifikasi & Profil
- **Tugas WMS:** Eksekusi `Penyimpanan (PUT)` dan `Transfer (TRF)` antar-rak/gudang dengan validasi barcode dan mutasi berpasangan (`transfer_keluar` / `transfer_masuk`).
- **Pusat Notifikasi:** Filter cepat (`Semua`, `Belum Dibaca`, `Peringatan`, `Logistik`, `Tugas WMS`) dengan sinkronisasi status `is_read`.
- **Profil & Panel Sinkronisasi:** Identitas dari `warehouse_officers`, unggah avatar (`avatars`), ganti kata sandi dengan indikator kekuatan + 4 syarat keamanan, serta pemantauan langsung antrean `SyncQueueLocal`.

---

## 🛠️ Tech Stack

| Lapisan | Teknologi & Paket |
| :--- | :--- |
| 📱 **Framework & State** | Flutter (Dart `^3.10.1`), GetX (`^4.7.3`) |
| 💾 **Database Lokal (Offline)** | `isar_community` (`^3.4.1`), `path_provider` (`^2.1.6`) |
| ☁️ **Backend Cloud** | `supabase_flutter` (`^2.18.6`) — PostgreSQL (25 tabel, 1 view, 1 RPC), Auth, Storage (3 bucket) |
| 🌐 **Jaringan & Sync** | `connectivity_plus` (`^7.3.2`) + DNS *reachability check*, `uuid` (`^4.7.0`) |
| 📷 **Kamera & Media** | `mobile_scanner` (`5.2.3`), `image_picker` (`^1.1.2`), `permission_handler` (`^11.0.1`) |
| 🧪 **QA & Static Analysis** | `flutter_test`, `flutter_lints` (`^6.0.0`), `dart analyze` |

> **Integritas Skema:** Seluruh satuan barang dikunci di level basis data menggunakan *constraint* `CHECK` (`Unit`, `Pcs`, `Set`, `Pack`, `Box`, `Dus`, `Roll`, `Meter`), dan *view* produk berjalan dengan `WITH (security_invoker = true)`.

---

## 📂 Struktur Folder Utama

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
├── seed_demo.sql                 # Data simulasi Toko Elektronik (idempoten)
└── env.json                      # Kredensial lokal (wajib di-.gitignore, jangan di-commit!)
```

---

## ⚡ Quick Start (Cara Jalanin di Lokal)

### 1. Setup Supabase
1. Buat *project* baru di Supabase, lalu jalankan [`supabase/schema.sql`](supabase/schema.sql) diikuti [`supabase/seed_demo.sql`](supabase/seed_demo.sql) di **SQL Editor**.
2. Buat 3 *bucket* di **Supabase Storage**: `product-images`, `avatars`, dan `pod-evidences` (sesuaikan *policy* akses untuk kebutuhan demo).
3. Tambahkan akun pengguna di **Authentication → Users**, lalu tautkan UUID akun tersebut ke kolom `auth_user_id` pada tabel `public.warehouse_officers`.

### 2. Konfigurasi Kredensial (`supabase/env.json`)
Buat file `supabase/env.json` di lokal *(sudah masuk `.gitignore`)*:

```json
{
  "SUPABASE_URL": "https://<project-ref>.supabase.co",
  "SUPABASE_ANON_KEY": "<your-supabase-publishable-or-anon-key>"
}
```

### 3. Install & Jalankan Aplikasi
```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # jalankan bila ada perubahan skema Isar
flutter run --dart-define-from-file=supabase/env.json
```

> [!TIP]
> Pengguna VS Code bisa langsung tekan **F5**—konfigurasi `--dart-define-from-file=supabase/env.json` sudah terpasang otomatis di `.vscode/launch.json`.

---

## 🧪 Analisis Statis & Pengujian

```powershell
# Cek kualitas kode (static analysis)
dart --suppress-analytics analyze

# Jalankan Unit & Widget Test (lokal, aman tanpa mengubah data Supabase live)
flutter test --no-pub
```

**Ringkasan Hasil Verifikasi Terakhir:**
- ✅ **`dart analyze`:** `0` *error*, `0` *warning* *(63 info `constant_identifier_names` pada `app_routes.dart` & `app_pages.dart`)*.
- ✅ **`flutter test`:** **5/5 lulus (100%)** — terdiri dari `4` *unit test* helper gambar/storage + `1` *widget smoke test* yang mencakup 16 alur UI utama.

---

## 🧭 Batasan Saat Ini & Rencana Pengembangan

Sebagai catatan transparansi teknis pada versi demo saat ini, beberapa fitur masih disiapkan untuk fase produksi berikutnya:

- [ ] **Auth & Keamanan Akun:** Integrasi SMTP nyata untuk *Lupa Kata Sandi* (`resetPasswordForEmail` / `verifyOTP`), sinkronisasi ubah email ke `auth.updateUser`, verifikasi sandi lama di sisi server, serta *auto-login* sesi `AuthSessionLocal` di *Splash Screen*.
- [ ] **Produktivitas & Ekspor:** Unggah berkas lampiran PR nyata, cetak label *barcode*/resi ke printer *thermal* Bluetooth, ekspor laporan ke PDF/Excel, serta dukungan satuan *custom*.
- [ ] **Skala Produksi Multi-Cabang:** Peningkatan notifikasi ke *Supabase Realtime stream* dan pengetatan *policy* RLS per `warehouse_id` serta klaim *role* JWT.
