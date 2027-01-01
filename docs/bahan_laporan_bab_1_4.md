# Bahan Audit Final Laporan Magang / KPI (Bab 1–4) — StockMaster WMS

Dokumen ini disusun melalui **audit *read-only*** terhadap kondisi aktual codebase Flutter (`application_magang`), [schema.sql](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/supabase/schema.sql), [pubspec.yaml](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/pubspec.yaml), serta hasil eksekusi resmi `dart --suppress-analytics analyze` dan `flutter test --no-pub`. Tidak ada file kode aplikasi, file test, maupun skema SQL yang diubah selama audit ini.

> **Catatan Audit:** Aplikasi bertema **Toko & Gudang Elektronik** khusus **Role Gudang** dengan arsitektur **Offline-First** (lokal: Isar DB; cloud: Supabase PostgreSQL, Auth, dan Storage). Identitas proyek lama telah dipisahkan sesuai ketentuan NDA. Akses ke log transkrip percakapan terpisah (`da100f88-4960-44fc-962f-3b1a47b1f665`) dibatasi sandbox, sehingga seluruh fakta di dokumen ini diverifikasi langsung dari *source code* aktual sebagai sumber kebenaran utama.

---

## 1. Status Integrasi 25 Tabel + 1 View + 1 RPC + 3 Bucket Storage

### 1.1 Tabel Database (`public.*`), View, dan RPC

| No | Objek Supabase | Modul | Koleksi / Model Isar | Repository / Service | Status Integrasi | Catatan |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `warehouses` | Master & Inventori | `WarehouseLocal` | `MasterRepository`, `SyncEngine` | **100% Aktif** | Read-Only di Role Gudang; mendukung `deleted_at`. |
| 2 | `racks` | Master & Inventori | `RackLocal` | `MasterRepository`, `SyncEngine` | **100% Aktif** | CRUD + *Delete Guard* (`usedSku == 0`) + soft-delete `deleted_at`. |
| 3 | `categories` | Master & Inventori | `CategoryLocal` | `MasterRepository`, `SyncEngine` | **100% Aktif** | CRUD (`Barang`/`Jasa`) + *Delete Guard* (`itemCount == 0`) + soft-delete `deleted_at`. |
| 4 | `suppliers` | Master & Inventori | `SupplierLocal` | `MasterRepository`, `SyncEngine` | **100% Aktif** | Read-Only tanpa kontak privat di Role Gudang. |
| 5 | `warehouse_officers` | Master & Auth | `OfficerProfileLocal` | `AuthRepository`, `SyncEngine` | **Aktif (Parsial Email Auth)** | Profil nama/email/avatar tersinkron; ubah email hanya memperbarui tabel `warehouse_officers`, **belum** memanggil `auth.updateUser(email)`. |
| 6 | `products` | Master & Inventori | `ProductLocal` | `ProductRepository`, `SyncEngine` | **100% Aktif** | Pull via `v_products_gudang` (bebas harga); write tanpa `harga_beli`/`harga_jual`; soft-delete & restore via Tong Sampah; `hard_delete` dinonaktifkan. |
| 7 | `inventory` | Master & Inventori | `InventoryLocal` | `ProductRepository`, `SalesCycleRepository`, `PurchaseCycleRepository`, `WmsTaskRepository`, `PersediaanOpsRepository` | **100% Aktif** | Saldo stok per `product × warehouse × rack`; mutasi atomik lewat RPC `apply_stock_mutation`. |
| 8 | `invoices` | Siklus Penjualan | `SalesInvoiceLocal` | `SalesCycleRepository`, `SyncEngine` | **100% Aktif** | Status bergerak `menunggu_packing` → `sudah_dipacking` → `dikirim` → `selesai`. |
| 9 | `invoice_items` | Siklus Penjualan | `InvoiceItemLocal` | `SalesCycleRepository`, `SyncEngine` | **100% Aktif** | Detail item pesanan per faktur untuk acuan packing. |
| 10 | `packings` | Siklus Penjualan | `PackingLocal` | `SalesCycleRepository`, `SyncEngine` | **100% Aktif** | Termasuk deduplikasi lokal (`deduplicateActivePackingsInTxn`) & guard anti double-packing. |
| 11 | `packing_items` | Siklus Penjualan | `PackingItemEmbed` (embedded di `PackingLocal`) | `SalesCycleRepository`, `SyncEngine` | **100% Aktif** | Push berurutan setelah header `packings` (`_items`). |
| 12 | `delivery_orders` | Siklus Penjualan | `DeliveryOrderLocal` | `SalesCycleRepository`, `SyncEngine` | **100% Aktif** | Guard anti duplikat DO per `packing_id`; memicu potong stok `keluar_sj`. |
| 13 | `proof_of_deliveries` | Siklus Penjualan | `PodLocal` | `SalesCycleRepository`, `SyncEngine` | **100% Aktif** | Wajib foto kamera langsung (`pod-evidences`) + nama penerima; tanpa tanda tangan/jabatan. |
| 14 | `purchase_requests` | Siklus Pembelian | `PurchaseRequestLocal` | `PurchaseCycleRepository`, `SyncEngine` | **Aktif (Lampiran Demo)** | PR dibuat dengan status `draf`/`menunggu_persetujuan`; kolom `lampiran_file` masih memakai nama file demo di UI (belum memakai `file_picker`/upload Storage). |
| 15 | `pr_items` | Siklus Pembelian | `PrItemEmbed` (embedded di `PurchaseRequestLocal`) | `PurchaseCycleRepository`, `SyncEngine` | **100% Aktif** | `remaining_qty` otomatis diperbarui saat GRN / koreksi GRN. |
| 16 | `goods_receipt_notes` | Siklus Pembelian | `GoodsReceiptLocal` | `PurchaseCycleRepository`, `SyncEngine` | **100% Aktif** | 1 daftar GRN terpadu (filter `Semua`/`Diterima`/`Dikoreksi`); guard anti double-GRN per `pr_id`. |
| 17 | `grn_items` | Siklus Pembelian | `GrnItemEmbed` (embedded di `GoodsReceiptLocal`) | `PurchaseCycleRepository`, `SyncEngine` | **100% Aktif** | Menyimpan `qty_po`, `qty_awal` (tetap utuh), `qty_diterima`, dan `kondisi`. |
| 18 | `grn_corrections` | Siklus Pembelian | `GrnCorrectionLocal` | `PurchaseCycleRepository`, `SyncEngine` | **100% Aktif** | Audit trail koreksi qty & alasan (tanpa `pin_verified_by`); memicu mutasi `koreksi_grn`. |
| 19 | `stock_batches` | Laporan & Umur Stok | `StockBatchLocal` | `PurchaseCycleRepository`, `PersediaanOpsRepository`, `SyncEngine` | **100% Aktif** | Dibuat otomatis saat GRN, disesuaikan saat koreksi GRN, dibaca untuk KPI `Stok Mengendap > 90 Hari` (fallback ke `InventoryLocal.updatedAt` bila belum ada batch). |
| 20 | `stock_opnames` | Stok Opname | `StockOpnameLocal` | `PersediaanOpsRepository`, `SyncEngine` | **100% Aktif** | Dilengkapi kunci `isSubmitting` & guard status `selesai` (baik di controller maupun repository). |
| 21 | `opname_items` | Stok Opname | `OpnameItemEmbed` (embedded di `StockOpnameLocal`) | `PersediaanOpsRepository`, `SyncEngine` | **100% Aktif** | Urutan FK push: `stock_opnames` dulu, lalu `opname_items`. |
| 22 | `inventory_logs` | Kartu Stok (Ledger) | `InventoryLogLocal` | Seluruh repo mutasi + `PersediaanOpsRepository` + `SyncEngine` | **100% Aktif** | Append-only audit trail (`qty_sebelum`, `qty_perubahan`, `qty_saldo_akhir`, `officer_id`). |
| 23 | `wms_tasks` | Tugas WMS | `WmsTaskLocal` | `WmsTaskRepository`, `SyncEngine` | **100% Aktif** | Role Gudang hanya mengeksekusi (`menunggu` → `sedang_diproses` → `selesai`/`dibatalkan`). |
| 24 | `wms_task_items` | Tugas WMS | `WmsTaskItemEmbed` (embedded di `WmsTaskLocal`) | `WmsTaskRepository`, `SyncEngine` | **100% Aktif** | Update progres scan barcode; push berurutan setelah `wms_tasks`. |
| 25 | `notifications` | Beranda & Notifikasi | `NotificationLocal` | `NotificationRepository`, `SyncEngine` | **Aktif (Delta Pull)** | Sync status baca (`is_read`) aktif; **belum** memakai WebSocket Supabase Realtime streaming (baru pull/refresh). |
| **View** | `v_products_gudang` | Keamanan RBAC | `ProductLocal` | `SyncEngine` | **100% Aktif** | `WITH (security_invoker = true)`; mengecualikan kolom `harga_beli` & `harga_jual`. |
| **RPC** | `apply_stock_mutation(...)` | Integritas Stok | `InventoryLocal` + `InventoryLogLocal` | `SyncEngine` | **100% Aktif** | `SECURITY DEFINER`, `SET search_path = public`, idempoten via `p_log_id`, resolusi `warehouse_id` dari `public.racks`. |

### 1.2 Supabase Storage (3 Bucket)

| Bucket Storage | Kolom Target | Helper / Lokasi Kode | Status Integrasi | Mekanisme |
| :--- | :--- | :--- | :--- | :--- |
| `product-images` | `products.photo_url` | `SupabaseService.uploadLocalImage`, `SyncEngine.syncPendingPhotos` | **100% Aktif** | Path `products/{productId}/main.{ext}`, `upsert: true`, cache-buster `?v=<ts>`, auto-upload file tertunda saat online. |
| `avatars` | `warehouse_officers.avatar_url` | `AuthRepository.updateOfficerAvatar`, `SyncEngine.syncPendingPhotos` | **100% Aktif** | Path `{officerId}.{ext}`, `upsert: true`, cache-buster `?v=<ts>`, fallback avatar inisial saat kosong. |
| `pod-evidences` | `proof_of_deliveries.foto_bukti_url` | `SalesCycleRepository.savePod`, `SyncEngine.syncPendingPhotos` | **100% Aktif** | Path `{deliveryOrderId}.{ext}`, khusus tangkapan kamera langsung, auto-upload bila diambil saat offline. |

### 1.3 Koleksi Isar Khusus Lokal Perangkat (5 Koleksi Non-Sync)

| Koleksi Isar | Peran | Status Pemakaian Aktual |
| :--- | :--- | :--- |
| `AuthSessionLocal` | Menyimpan cache `officerId`, `email`, `activeWarehouseId`, `lastLoginAt` | **Aktif** (tulis saat login/profil, hapus saat logout). *Belum* dipakai auto-login di `SplashController`. |
| `SyncQueueLocal` | Outbox antrean mutasi FIFO offline (`pending`/`failed`, `retryCount`, `lastError`) | **Aktif** (otomatis dikuras `SyncEngine` saat internet kembali). |
| `AppSettingsLocal` | Menyimpan `lastSyncAt`, `themeMode`, `primaryColorArgb` | **Parsial** (`lastSyncAt` aktif; `ThemeService` masih menyimpan preferensi tema di memori). |
| `PrinterSettingsLocal` | Preferensi printer thermal Bluetooth & ukuran label | **Siap pakai (belum disambungkan)** — pengaturan printer/cetak masih demo UI. |
| `PrintQueueLocal` | Antrean sementara cetak label barcode | **Siap pakai (belum disambungkan)** — tab Barcode masih memakai list memori. |

### 1.4 Fitur Autentikasi & Utilitas yang Belum Terhubung ke Cloud / Hardware

| Fitur | Status Aktual | Lokasi Kode |
| :--- | :--- | :--- |
| **Lupa Kata Sandi** (`resetPasswordForEmail`, `verifyOTP`, `updateUser`) | **Belum terintegrasi (Demo UI)** | [forgot_password_controller.dart](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/lib/app/modules/auth/forgot_password/controllers/forgot_password_controller.dart) |
| **Auto-Login / Cek Sesi di Splash** | **Belum terintegrasi** (selalu mengarah ke `Routes.LOGIN`) | [splash_controller.dart](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/lib/app/modules/auth/splash/controllers/splash_controller.dart) |
| **Verifikasi Kata Sandi Lama** pada `Ubah Kata Sandi` | **Parsial** (hanya cek tidak kosong di UI) | [profil_controller.dart](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/lib/app/modules/profil/controllers/profil_controller.dart) |
| **Lampiran PR** (`rekap_kebutuhan_gudang.pdf`) | **Demo UI** (belum upload file nyata ke Storage) | [buat_pr_view.dart](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/lib/app/modules/aktivitas/siklus_pembelian/views/buat_pr_view.dart) |
| **Cetak PDF / Resi / Berita Acara / Label Thermal & Ekspor Laporan** | **Demo UI** (menampilkan snackbar simulasi) | `detail_produk_view.dart`, `detail_pengepakan_view.dart`, `detail_surat_jalan_view.dart`, `detail_pr_view.dart`, `detail_grn_view.dart`, `detail_tugas_wms_view.dart`, `stok_opname_view.dart`, `laporan_stok_controller.dart` |
| **Tambah Satuan Custom** | **Demo UI** (snackbar; satuan DB dikunci lewat CHECK constraint) | `form_produk_view.dart` |
| **Persistensi Tema Gelap/Terang** | **Memori lokal** (belum disimpan ke `AppSettingsLocal`) | [theme_service.dart](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/lib/app/modules/theme/theme_service.dart) |

---

## 2. Ringkasan Arsitektur & Teknologi (Bahan Bab 2 & Bab 3)

### 2.1 Stack & Versi Paket Aktual (`pubspec.yaml`)

| Kategori | Paket / Teknologi | Versi (`pubspec.yaml`) | Fungsi Utama |
| :--- | :--- | :--- | :--- |
| Bahasa / SDK | Dart SDK (Flutter) | `^3.10.1` | Bahasa pemrograman & framework lintas platform |
| State & Routing | `get` (GetX) | `^4.7.3` | State management reaktif (`Obx`), Dependency Injection, navigasi bernama |
| Database Offline | `isar_community` | `^3.4.1` | Basis data NoSQL lokal cepat di perangkat |
| Binary Native Isar | `isar_community_flutter_libs` | `^3.4.1` | Library native Isar untuk Android/iOS |
| Code Generator Isar | `isar_community_generator` + `build_runner` | `^3.4.1` / `^2.15.1` | Pembuatan skema `.g.dart` untuk 25 `@collection` (20 sync + 5 lokal) |
| Backend Cloud | `supabase_flutter` | `^2.18.6` | PostgreSQL REST/PostgREST, RPC, Auth (JWT), dan Storage |
| Deteksi Jaringan | `connectivity_plus` | `^7.3.2` | Pemantauan perubahan Wi-Fi / data seluler real-time |
| Identitas Unik | `uuid` | `^4.7.0` | Generator UUID v4 client-side (PK sinkron & `p_log_id` idempotensi) |
| Kamera & Scan Barcode | `mobile_scanner` | `5.2.3` *(di-pin)* | Pemindaian barcode live kamera + kontrol senter (*torch*) |
| Foto / Media | `image_picker` | `^1.1.2` | Pengambilan foto kamera langsung (POD/Tugas) & galeri (Produk/Profil) |
| Izin Runtime | `permission_handler` | `^11.0.1` | Dependensi manajemen izin runtime Android (opsional/eksplisit) |
| Path Lokal | `path_provider` | `^2.1.6` | Lokasi direktori penyimpanan database Isar di perangkat |
| Kualitas Kode | `flutter_lints` + `flutter_test` | `^6.0.0` | Analisis statis & pengujian unit/widget |

### 2.2 Arsitektur Offline-First & Idempotensi (`SyncEngine`)

1. **Kunci Sinkronisasi UUID v4:** Seluruh 20 koleksi sinkron memakai `id` bertipe `String` (UUID v4) di Isar dan `UUID` di PostgreSQL — bukan auto-increment integer — agar record yang dibuat saat offline tidak bentrok ID ketika disinkronkan.
2. **Deteksi Online/Offline Nyata:** `SyncEngine._refreshConnectivity()` menggabungkan event `connectivity_plus` dengan `InternetAddress.lookup(host)` (timeout 3 detik) ke host Supabase. Saat Wi-Fi aktif tetapi tanpa akses internet/kuota, status otomatis turun menjadi **Offline (Isar)**. Timer pemulihan ringan (15 detik) aktif **hanya** ketika sedang offline atau masih terdapat antrean pending.
3. **Alur Tulis (*Direct Push* vs *Outbox Queue*):**
   - Seluruh operasi tulis selalu **menyimpan ke Isar lokal lebih dulu** agar UI instan.
   - Bila **online** + Supabase aktif + sesi JWT valid, `SyncEngine.executeOrQueue(...)` langsung mengirim mutasi ke Supabase (`SyncQueueLocal` tetap `0`).
   - Bila **offline**, belum login, atau gagal karena jaringan putus, mutasi masuk ke **`SyncQueueLocal`** (FIFO berdasarkan `createdAt`), lalu otomatis terkuras saat koneksi kembali.
4. **Pemisahan `create` vs `update`:** `create` memakai `.upsert(payload)`, sedangkan `update` memakai `.update(body).eq('id', entityId).select('id')` (menghapus key `id` dari body) agar update parsial (seperti pulihkan produk, toggle aktif, atau ubah `is_read` notifikasi) tidak melanggar constraint `NOT NULL`.
5. **Delta Pull Aman:** `pullMasterAndPersediaan()` menarik baris baru berdasarkan `updated_at > lastSyncAt` (`created_at` untuk `inventory_logs`, `corrected_at` untuk `grn_corrections`). Record lokal dengan `syncStatus != 'synced'` **tidak ditimpa** oleh hasil pull.
6. **Idempotensi Mutasi Stok (`p_log_id`):** Setiap perubahan saldo stok menghasilkan UUID `p_log_id` di client. Di PostgreSQL, RPC `apply_stock_mutation` mengecek `EXISTS (SELECT 1 FROM public.inventory_logs WHERE id = p_log_id)`; jika sudah tercatat, saldo akhir dikembalikan tanpa menggandakan pengurangan/penambahan stok.
7. **Resolusi Gudang Lintas Lokasi:** Di dalam `apply_stock_mutation`, `warehouse_id` selalu diambil dari `public.racks.warehouse_id` milik `p_rack_id` (dan dikunci `FOR UPDATE` pada baris `inventory`), sehingga transfer lintas gudang tetap akurat dan aman dari *race condition*.

```mermaid
flowchart LR
    UI["UI Flutter (GetX)"] --> Repo["Repository Layer"]
    Repo --> Isar["Isar DB Lokal (UUID + syncStatus)"]
    Repo --> Exec{"SyncEngine.executeOrQueue()"}
    Exec -->|"Online + Sesi JWT Aktif"| Supa["Supabase (PostgREST / RPC / Storage)"]
    Exec -->|"Offline / Gagal Jaringan"| Queue["SyncQueueLocal (Outbox FIFO)"]
    Conn["connectivity_plus + DNS Lookup (3s)"] -->|"Online Kembali / Timer 15s"| Queue
    Queue -->|"Push Berurutan (Header -> Items)"| Supa
    Supa -->|"Delta Pull (v_products_gudang, updated_at > lastSyncAt)"| Isar
    Supa -.->|"Upload Media Tertunda (syncPendingPhotos)"| Storage["Supabase Storage (3 Bucket)"]
```

### 2.3 Aturan Keamanan, RBAC Role Gudang & Integritas Data

- **Row Level Security (RLS):** Aktif pada seluruh 25 tabel di `schema.sql` khusus peran `TO authenticated`. `warehouses` dan `suppliers` hanya memiliki policy `SELECT` (Read-Only untuk Role Gudang); `inventory_logs` hanya memiliki policy `SELECT` dan `INSERT` (immutable ledger).
- **Proteksi Harga (HPP & Harga Jual):** Kolom `products.harga_beli` dan `products.harga_jual` tetap disimpan di database untuk ERP multi-role, tetapi:
  - Query pull Role Gudang wajib melalui view **`public.v_products_gudang`** (`WITH (security_invoker = true)`) yang tidak mengekspose kolom harga.
  - Payload `saveProduct` dari Role Gudang tidak menyertakan `harga_beli` / `harga_jual` agar harga di server tidak tertimpa menjadi `0`.
  - Seluruh layar Role Gudang (Detail Produk, Stok Opname, Laporan Umur Persediaan) bebas dari tampilan Rupiah; kartu nilai diganti menjadi **`Stok Mengendap > 90 Hari`**.
- **Soft-Delete & Integritas Referensial:**
  - Ke-4 tabel master (`warehouses`, `racks`, `categories`, `products`) memiliki `deleted_at` (`TIMESTAMPTZ`).
  - FK transaksi memakai `ON DELETE RESTRICT` untuk mencegah penghapusan master yang masih dipakai histori.
  - `hard_delete` pada `products` dinonaktifkan di `SyncEngine` maupun UI Tong Sampah (hanya tersedia tombol **Pulihkan**).
- **Delete Guard di UI & Repository:**
  - **Produk:** hanya dapat dipindah ke Tong Sampah bila total stok = `0`.
  - **Rak:** hanya dapat di-soft-delete bila `usedSku == 0`.
  - **Kategori:** hanya dapat di-soft-delete bila `itemCount == 0`.
- **Pemisahan Wewenang & Penyederhanaan Keamanan:**
  - Role Gudang tidak memiliki menu pembuatan **Tugas WMS** maupun persetujuan **PR → PO** (kewenangan Admin/Manager/Procurement), serta tidak menampilkan kontak privat pemasok.
  - Kolom/fitur usang yang sudah dihapus dari skema: `pin_otorisasi`, `pin_verified_by`, `tanda_tangan` (diganti foto kamera POD + nama penerima), `jabatan`, dan `racks.zona`.
- **Kunci Satuan Elektronik:** Constraint `CHECK` pada tabel `products`, `invoice_items`, `packing_items`, `pr_items`, `grn_items`, dan `wms_task_items` mengunci satuan ke: `Unit`, `Pcs`, `Set`, `Pack`, `Box`, `Dus`, `Roll`, `Meter`.

---

## 3. Alur Bisnis / FSM & Struktur Modul (Bahan Bab 3)

### 3.1 Finite State Machine (FSM) per Modul

1. **Persediaan & Master Data (`products`, `racks`, `categories`, `warehouses`, `suppliers`):**
   - `warehouses` & `suppliers`: Read-Only (`aktif` / `nonaktif`).
   - `racks` & `categories`: `aktif` ↔ `nonaktif`, lalu soft-delete (`deleted_at != NULL`) jika lolos *Delete Guard*.
   - `products`: `aktif` ↔ `nonaktif` → soft-delete ke **Tong Sampah** (`deleted_at != NULL, is_active = false`, hanya jika stok `0`) → **Pulihkan** (`deleted_at = NULL, is_active = true`). Penyesuaian stok manual mencatat `penyesuaian_manual` ke `inventory_logs`.

2. **Siklus Penjualan (Stok Keluar):**
   ```mermaid
   flowchart LR
       A["Faktur (menunggu_packing)"] --> B["Packing (sudah_dipacking / draf)<br/>+ Pecah Koli"]
       B --> C["Surat Jalan / DO (dalam_pengiriman)<br/>RPC: keluar_sj (Potong Stok)"]
       C --> D["POD (dikonfirmasi_pod)<br/>Foto Kamera + Nama Penerima"]
       D --> E["Faktur (selesai)"]
   ```
   - Guard: anti double-packing per `invoice_id`, anti duplikat Surat Jalan per `packing_id`, dan validasi wajib foto kamera langsung sebelum konfirmasi POD.

3. **Siklus Pembelian (Stok Masuk):**
   ```mermaid
   flowchart LR
       A["PR (draf / menunggu_persetujuan)"] --> B["PO Disetujui (disetujui_po)<br/>oleh Admin / Procurement"]
       B --> C["GRN (diterima)<br/>RPC: masuk_grn (Tambah Stok) + stock_batches"]
       C --> D["Koreksi Qty Opsional (dikoreksi)<br/>grn_corrections + RPC: koreksi_grn"]
   ```
   - Guard: PR berstatus `menunggu_persetujuan` ditolak masuk ke GRN; anti double-GRN per `pr_id`; 1 daftar GRN terpadu dengan filter chip (`Semua`, `Diterima`, `Dikoreksi`); `qty_awal` tidak ditimpa saat koreksi.

4. **Stok Opname (`stock_opnames` & `opname_items`):**
   - `menghitung` (input tanggal kalender DatePicker + simpan draft `qty_fisik` real-time) → `selesai` (kunci `isSubmitting`, tolak eksekusi ulang jika sudah `selesai`).
   - Hanya item dengan `selisih != 0` yang memicu RPC `apply_stock_mutation` (`opname_surplus` untuk `+`, `opname_susut` untuk `-`).

5. **Tugas WMS (`wms_tasks` & `wms_task_items`):**
   - `menunggu` → `sedang_diproses` (progres scan barcode `qty_diproses` & `kemajuan_persen`) → `selesai` (100%, terkunci permanen) atau `dibatalkan` (tanpa mutasi stok).
   - `PUT` (Penyimpanan): `rack_asal_id == NULL` memicu `transfer_masuk` ke rak tujuan; `rack_asal_id != NULL` memicu pasangan `transfer_keluar` + `transfer_masuk`.
   - `TRF` (Transfer Antar Rak/Gudang): memicu pasangan `transfer_keluar` (`-qty` di gudang rak asal) dan `transfer_masuk` (`+qty` di gudang rak tujuan).

6. **Beranda, Scan Barcode & Notifikasi:**
   - **Beranda:** KPI live (`SKU AKTIF`, `PACKING`, `PR AKTIF`), kartu statistik `Tugas WMS`, daftar `Peringatan Stok Rendah` (tap → `DetailProdukView`), serta status jaringan/sinkron live.
   - **Scan Barcode Cepat (Ad-Hoc):** kamera live + senter (tanpa upload galeri); sukses → `DetailProdukView`, gagal → dialog `Barcode Tidak Dikenali`.
   - **Notifikasi:** filter `Semua`, `Belum Dibaca`, `Peringatan / Alert`, `Logistik`, `Tugas WMS`; menandai 1 item / batch `Tandai Dibaca` menyinkronkan `is_read = true` dan menurunkan badge lonceng secara reaktif di seluruh tab induk.

### 3.2 Ringkasan Relasi Antar-Tabel Utama (Bahan ERD & Kamus Data)

| Tabel Induk (1) | Tabel Anak (N) | Foreign Key / Kardinalitas | Kebijakan Hapus (`ON DELETE`) |
| :--- | :--- | :--- | :--- |
| `warehouses` | `racks`, `inventory`, `stock_batches`, `delivery_orders`, `purchase_requests`, `goods_receipt_notes`, `stock_opnames`, `wms_tasks`, `inventory_logs` | `warehouse_id` (1:N) | `RESTRICT` (`SET NULL` pada `warehouse_officers`/`notifications`) |
| `categories` | `products` | `category_id` (1:N) | `RESTRICT` |
| `suppliers` | `products`, `purchase_requests`, `goods_receipt_notes` | `supplier_id` (1:N) | `SET NULL` (produk/PR), `RESTRICT` (GRN) |
| `racks` | `inventory`, `stock_batches`, `wms_task_items` (`rack_asal_id`/`rack_tujuan_id`) | `rack_id` (1:N) | `RESTRICT` (`SET NULL` pada `default_rack_id`, `inventory_logs.rack_id`, `rack_asal_id`) |
| `products` | `inventory`, `invoice_items`, `packing_items`, `pr_items`, `grn_items`, `grn_corrections`, `stock_batches`, `opname_items`, `inventory_logs`, `wms_task_items` | `product_id` (1:N) | `RESTRICT` |
| `auth.users` | `warehouse_officers` | `auth_user_id` (1:1 nullable) | `SET NULL` |
| `invoices` | `invoice_items`, `packings` | `invoice_id` (1:N) | `CASCADE` (`invoice_items`), `RESTRICT` (`packings`) |
| `packings` | `packing_items`, `delivery_orders` | `packing_id` (1:N) | `CASCADE` (`packing_items`), `RESTRICT` (`delivery_orders`) |
| `delivery_orders` | `proof_of_deliveries` | `delivery_order_id` (**1:1 UNIQUE**) | `CASCADE` |
| `purchase_requests` | `pr_items`, `goods_receipt_notes` | `pr_id` (1:N) | `CASCADE` (`pr_items`), `SET NULL` (`goods_receipt_notes`) |
| `goods_receipt_notes` | `grn_items`, `grn_corrections`, `stock_batches` | `grn_id` (1:N) | `CASCADE` (`grn_items`), `RESTRICT` (`grn_corrections`), `SET NULL` (`stock_batches`) |
| `stock_opnames` | `opname_items` | `opname_id` (1:N) | `CASCADE` |
| `wms_tasks` | `wms_task_items` | `task_id` (1:N) | `CASCADE` |

### 3.3 Struktur Modul Aplikasi (`lib/app/`)

- **`data/local/`:** `isar_service.dart` + `collections/` (`master_collections.dart`, `transaction_collections.dart`, `ops_collections.dart`, `local_only_collections.dart` beserta `.g.dart`).
- **`data/remote/`:** `supabase_service.dart`.
- **`data/sync/`:** `sync_engine.dart`.
- **`data/repositories/`:** `auth_repository.dart`, `master_repository.dart`, `product_repository.dart`, `sales_cycle_repository.dart`, `purchase_cycle_repository.dart`, `wms_task_repository.dart`, `notification_repository.dart`, `persediaan_ops_repository.dart`.
- **`modules/` (arsitektur GetX `bindings/`, `controllers/`, `views/`):**
  - `auth/` (`splash`, `login`, `forgot_password`)
  - `home/` + anak `tugas_wms/`
  - `aktivitas/` + anak `siklus_penjualan/` & `siklus_pembelian/`
  - `persediaan/` + anak `stok_produk/`, `stok_opname/`, `rak/`, `kategori/`, `gudang/`, `pemasok/`, `laporan_stok/`
  - `notifikasi/`, `profil/`, `scanner/`, `theme/`

---

## 4. Matriks Pengujian Aktual (Bahan Bab 4)

### 4.1 Hasil Resmi Verifikasi Otomatis

| Perintah Pengujian | Exit Code | Durasi | Ringkasan Hasil |
| :--- | :-: | :-: | :--- |
| `dart --suppress-analytics analyze` | `0` | `19s` | **`0` error, `0` warning**, `63` info lint (`constant_identifier_names` di `app_routes.dart` & `app_pages.dart`). |
| `flutter test --no-pub` | `0` | `40s` | **`+5: All tests passed!`** (`4` unit test di `storage_helpers_test.dart` + `1` widget/smoke test menyeluruh 16 alur di `widget_test.dart`). |

### 4.2 Tabel *Black-Box Testing* Siap Salin

| No | Skenario / Modul | Aksi Pengujian | Hasil yang Diharapkan | Status |
| :-: | :--- | :--- | :--- | :-: |
| 1 | Helper Storage (`storage_helpers_test.dart`) | Uji `resolveImageMeta` untuk `.png`, `.WEBP`, `.gif`, `.jpg`, dan tanpa ekstensi | Ekstensi dan MIME `contentType` dikenali tepat (default `jpg`/`image/jpeg`) | **Lulus** |
| 2 | Resolver Gambar (`storage_helpers_test.dart`) | File lokal masih ada vs path hilang vs URL remote kosong | Prioritaskan file lokal jika ada, fallback ke URL Supabase bila file lokal hilang, atau kembalikan lokal jika URL kosong | **Lulus** |
| 3 | Splash → Login → Beranda | Jalankan aplikasi, masukkan email & sandi demo, ketuk `Masuk ke Sistem` | Masuk ke `WMS StockMaster` dan tampil KPI Beranda | **Lulus** |
| 4 | Stok Produk & Tong Sampah | Buka `Stok Produk`, `Tong Sampah Produk`, dan `Form Tambah Produk` | Daftar tampil; Tong Sampah hanya menyediakan `Pulihkan` (tanpa hapus permanen); form punya tombol Kamera, Galeri, & Scan Barcode | **Lulus** |
| 5 | Detail Produk (4 Tab & RBAC Harga) | Buka `Speaker Bluetooth Mini`, cek tab `Detail`, `Stok` (modal blur sesuaikan), `Riwayat`, `Barcode`, lalu coba hapus | Tidak ada HPP/Harga Jual; modal sesuaikan stok memperbarui saldo (`70 Unit`); popup riwayat tampil; Delete Guard menolak hapus saat stok > 0 | **Lulus** |
| 6 | Rak, Gudang, Kategori & Pemasok | Buka modal tambah Rak/Kategori, cek Gudang Read-Only, uji Delete Guard Kategori, buka Detail Pemasok → `Ajukan Restock (PR)` | Gudang bebas tombol Edit/Hapus; Delete Guard menolak hapus kategori terpakai; PR terarahkan ke tab Siklus Pembelian | **Lulus** |
| 7 | Laporan & Kartu Stok | Buka tab `Umur Persediaan`, `Pergerakan Barang`, dan detail `Kartu Stok` | Tanpa `Total Nilai`; tampil metrik `Stok Mengendap` dan `Histori Transaksi Kronologis` | **Lulus** |
| 8 | Siklus Penjualan (4 Tahap) | `Mulai Packing` → `Pecah Koli`/`Hapus Pecahan` → `Buat Surat Jalan` → `Konfirmasi POD` (uji tanpa foto & dengan foto) | Validasi wajib foto kamera aktif; setelah foto ada, status terkunci `Selesai (POD)` | **Lulus** |
| 9 | Siklus Pembelian (PR → GRN → Koreksi) | Buat PR (DatePicker + cari produk) → guard PR belum PO → proses PR PO ke GRN (DatePicker) → `Ajukan Koreksi Qty` → filter `Dikoreksi` | PR `Menunggu Persetujuan` ditolak lanjut GRN; GRN tampil di 1 daftar terpadu; koreksi mengubah status ke `Dikoreksi` | **Lulus** |
| 10 | Stok Opname | Pilih tanggal DatePicker, lihat modal `Detail Opname`, mulai sesi baru, tambah `+1` fisik (`Surplus +1`), ketuk `Selesaikan & Sesuaikan` | Sesi selesai & kembali ke `Hitung Stok Langsung` tanpa nominal Rupiah | **Lulus** |
| 11 | Beranda, Scan Cepat & Tugas WMS | Klik peringatan stok rendah, scan barcode salah & benar (`8991001000011`), proses `TRF-261019-001` & `TRF-261019-002` (barcode read-only) | Barcode tidak dikenali memunculkan popup; barcode benar membuka Detail Produk; progres Tugas WMS naik (`4% → 8% → 100%`) lalu terkunci `Tugas Selesai` | **Lulus** |
| 12 | Notifikasi Gudang | Buka notif belum dibaca (`3 → 2 → 1`), klik CTA stok menipis, tekan `Tandai Dibaca` | Angka badge lonceng turun sinkron di seluruh halaman hingga hilang saat `0` | **Lulus** |
| 13 | Profil, Kekuatan Sandi, Sync & Logout | Uji modal foto profil, simpan profil, uji bar sandi (`Sangat Lemah → Cukup → Kuat`), switch offline (`2 Transaksi Lokal`) → `Sinkronkan` (`0`), lalu `Keluar dari Akun` | Validasi 4 syarat sandi aktif; simulasi outbox kembali `0`; keluar kembali ke layar Login | **Lulus** |

> *Catatan untuk Bab 4:* Pengujian otomatis di atas berjalan pada mode `Get.testMode = true` (verifikasi alur UI, state, guard, dan helper murni). Pengujian langsung terhadap **Supabase live** dan **Isar native di HP fisik** dapat dilengkapi menggunakan bukti tangkapan layar dari panduan [checklist_verifikasi_db.md](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/docs/checklist_verifikasi_db.md) (14 langkah verifikasi manual).

---

## 5. Temuan Celah Minor & Saran Pengembangan

Daftar jujur berikut sangat tepat dicantumkan di subbab **Keterbatasan Sistem & Saran Pengembangan** (Bab 4 / Bab 5):

1. **Lupa Kata Sandi Masih Mode Demo:** [forgot_password_controller.dart](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/lib/app/modules/auth/forgot_password/controllers/forgot_password_controller.dart) masih memakai `Future.delayed` (TODO `resetPasswordForEmail`, `verifyOTP`, `updateUser`). Tidak perlu tabel tambahan di `schema.sql`, tetapi memerlukan konfigurasi SMTP/Email Template pada Supabase Auth.
2. **Sinkronisasi Perubahan Email ke `auth.users`:** `AuthRepository.updateOfficerProfile` hanya memperbarui `public.warehouse_officers.email`, belum memanggil `supabase.auth.updateUser(UserAttributes(email: ...))`, sehingga email login tetap menggunakan alamat lama di `auth.users`.
3. **Verifikasi Kata Sandi Lama Belum Dilakukan di Server:** `ProfilController.updatePassword` baru memeriksa kolom *Kata Sandi Saat Ini* tidak kosong di sisi UI sebelum memanggil `auth.updateUser`.
4. **Auto-Login Splash & Persistensi Tema/Printer:** `SplashController` selalu mengarahkan ke `Routes.LOGIN` (belum memeriksa `AuthSessionLocal`/JWT aktif), `ThemeService` belum membaca/menulis ke `AppSettingsLocal`, dan `PrinterSettingsLocal`/`PrintQueueLocal` belum dihubungkan ke printer thermal Bluetooth sungguhan.
5. **Lampiran PR, Cetak PDF, & Ekspor Laporan:** Pemilihan file lampiran pada `BuatPrView`, cetak resi/label/Berita Acara PDF, ekspor Excel/PDF laporan stok, serta tambah satuan custom masih berupa *placeholder* snackbar demo UI.
6. **Lookup Scan Barcode Cepat & Realtime Notifikasi:** Pada [barcode_scanner_view.dart](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/lib/app/modules/scanner/views/barcode_scanner_view.dart), lookup barcode ad-hoc masih memfilter list `stokCtrl.products` di memori (sudah terisi data Isar bila sudah di-load, tetapi belum query langsung ke koleksi Isar ketika dibuka dingin). Selain itu, `notifications` belum memakai *Supabase Realtime stream* (masih delta pull/refresh).
7. **Kebijakan RLS Multi-Gudang & Multi-Role:** Policy CRUD pada tabel operasional saat ini masih bersifat dasar (`TO authenticated USING (true)`). Untuk skala produksi, disarankan memperketat policy RLS per `warehouse_id` dan klaim `role` petugas (JWT) agar isolasi data antar-cabang & antar-divisi semakin kuat.
8. **Peringatan Analisis Statis Minor (`info`):** Terdapat `63` lint info `constant_identifier_names` di `app_routes.dart` dan `app_pages.dart` (konvensi bawaan generator GetX CLI) yang tidak memengaruhi kompilasi maupun performa.
9. **Komentar `TODO` Lama di Beberapa Controller:** Beberapa komentar `// TODO (Isar DB): ...` lama masih tertinggal di `siklus_pembelian_controller.dart`, `siklus_penjualan_controller.dart`, `tugas_wms_controller.dart`, `notifikasi_controller.dart`, dan `stok_opname_controller.dart` padahal repository Isar + Supabase untuk modul-modul tersebut sudah aktif; dapat dirapikan saat *maintenance* dokumentasi kode.
10. **Catatan Fallback Data Uji:** Saat menjalankan `flutter test` (`Get.testMode`) atau ketika `Isar` belum berisi baris, beberapa controller mempertahankan data fallback demo Elektronik. Dalam produksi, seluruh data dibaca dari Isar setelah initial pull login.
