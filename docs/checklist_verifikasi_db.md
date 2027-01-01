# Checklist Verifikasi Manual DB — StockMaster WMS (Tahap 1: Isar + Supabase)

Panduan ini disusun 100% berdasarkan implementasi aktual **Tahap 1** di folder `lib/` dan `supabase/`. Gunakan checkbox `- [ ]` sambil mengecek aplikasi di HP, **Isar Inspector** *(mode debug)*, dan **Supabase Table Editor**.

> **Catatan Persiapan Sebelum Mulai:**
> - Pastikan [schema.sql](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/supabase/schema.sql) dan [seed_demo.sql](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/supabase/seed_demo.sql) sudah dijalankan di Supabase SQL Editor.
> - Pastikan akun `rhiki@stockmaster.com` sudah ada di **Authentication → Users** dan kolom `auth_user_id` di tabel `public.warehouse_officers` sudah terisi UUID user tersebut.
> - Jalankan aplikasi dengan file env lokal (yang sudah di-ignore di `.gitignore`):
>   ```bash
>   flutter run --dart-define-from-file=supabase/env.json
>   ```
> - Pastikan log terminal **tidak** menampilkan pesan `SUPABASE_URL / SUPABASE_ANON_KEY belum diset`.
> - **Catatan Jujur Tahap 1:** Upload foto ke Supabase Storage (`avatars` & `product-images`) dan alur `Lupa Kata Sandi` (`resetPasswordForEmail`) **belum** disambungkan (foto baru disimpan ke `localPhotoPath` lokal HP).

---

## Ringkasan Alur Pengecekan

`Login` → `Profil & Sync` → `Persediaan (KPI)` → `Gudang (Read-Only)` → `Pemasok (Read-Only)` → `Rak (CRUD + Delete Guard)` → `Kategori (CRUD + Delete Guard)` → `Stok Produk (CRUD + Soft Delete + Restore + Hard Delete)` → `Detail Produk (Riwayat & Adjust Stok RPC)` → `Ubah Profil & Ubah Password` → `Tes Offline-First & Idempotensi Retry` → `Logout`

---

## 1. Login & Initial Pull Sync

- [ ] **Langkah & Tombol di UI:**
  1. Tunggu Splash selesai hingga masuk halaman **Masuk Akun Gudang**.
  2. Uji dulu salah password (`rhiki@stockmaster.com` / `salah123`) → ketuk **`Masuk ke Sistem`**.
  3. Setelah alert gagal muncul, masukkan password yang benar lalu ketuk **`Masuk ke Sistem`**.
- **Efek di Isar (Lokal HP):**
  - `AuthSessionLocal` (singleton `isarId = 0`): terisi `officerId`, `email`, `activeWarehouseId`, `lastLoginAt`.
  - `OfficerProfileLocal`: tersimpan profil petugas dengan `syncStatus = 'synced'`.
  - Initial pull (`SyncEngine.pullMasterAndPersediaan(full: true)`) mengisi koleksi:
    `WarehouseLocal`, `SupplierLocal`, `RackLocal`, `CategoryLocal`, `ProductLocal` (`hargaBeli = 0`, `hargaJual = 0`), `InventoryLocal`, `InventoryLogLocal` — semua `syncStatus = 'synced'`.
  - `AppSettingsLocal` (`isarId = 0`): `lastSyncAt` terisi waktu UTC saat ini.
- **Efek di Supabase (Table Editor):**
  - **Authentication → Users:** `last_sign_in_at` untuk `rhiki@stockmaster.com` diperbarui.
  - Tidak ada perubahan data (hanya `SELECT` pada `warehouse_officers` filter `auth_user_id`, `warehouses`, `suppliers`, `racks`, `categories`, view **`v_products_gudang`**, `inventory`, dan `inventory_logs`).
- **Indikator Lulus:**
  - Password salah ditolak dengan snackbar **`Gagal Masuk`**.
  - Password benar membawa user ke **Beranda** tanpa crash.
  - Data di Isar Inspector terisi sesuai jumlah baris `seed_demo.sql` (`warehouses`: 3, `racks`: 6, `categories`: 6, `suppliers`: 4, `products`: 12 termasuk 2 arsip, `inventory`: 13, `inventory_logs`: 4).

---

## 2. Tab Profil — Cek Identitas & Sinkronisasi Manual

- [ ] **Langkah & Tombol di UI:**
  1. Ketuk tab **`Profil`** di bottom navbar.
  2. Periksa hero banner & card **`Info Akun`**.
  3. Ketuk tombol **`Sinkronkan Sekarang`**.
  4. Ketuk menu **`Sinkronisasi Offline`** untuk memeriksa status koneksi & antrean.
- **Efek di Isar (Lokal HP):**
  - Membaca `AuthSessionLocal`, `OfficerProfileLocal`, `WarehouseLocal` (`namaGudang`), dan `SyncQueueLocal` (`status == 'pending' || 'failed'`).
  - Saat **`Sinkronkan Sekarang`** ditekan, `AppSettingsLocal.lastSyncAt` diperbarui.
- **Efek di Supabase (Table Editor):**
  - Hanya operasi push outbox jika ada antrean, lalu delta `SELECT` (`updated_at > lastSyncAt` / `created_at > lastSyncAt` untuk `inventory_logs`).
- **Indikator Lulus:**
  - Nama petugas, email, role (`Petugas Gudang`), **`ID Pengguna`** (`#GDG-2026-01`), **`Gudang Default`** (`Gudang Utama`), **`Bergabung`**, dan **`Login Terakhir`** tampil sesuai baris `warehouse_officers`.
  - Badge **`Sinkronisasi Offline`** menampilkan **`Aman`** (`Online • ... • 0 antrean`).

---

## 3. Tab Persediaan — Ringkasan KPI Live

- [ ] **Langkah & Tombol di UI:**
  1. Ketuk tab **`Persediaan`** di bottom navbar.
  2. Catat angka pada kartu **`Total Produk`**, **`Stok Menipis`**, dan **`Stok Habis`**.
  3. Lakukan *pull-to-refresh* (tarik layar ke bawah).
- **Efek di Isar (Lokal HP):**
  - `PersediaanController.loadSummaryFromIsar()` menghitung langsung dari `ProductLocal` (`deletedAt == null`) dan `InventoryLocal`, serta `AuthSessionLocal`/`WarehouseLocal` untuk badge gudang aktif.
  - Pull-to-refresh memicu `SyncEngine.syncAndPull()`.
- **Efek di Supabase (Table Editor):**
  - Pull delta dari `warehouses`, `suppliers`, `racks`, `categories`, `v_products_gudang`, `inventory`, dan `inventory_logs`.
- **Indikator Lulus:**
  - Sesuai `seed_demo.sql`: **`Total Produk = 10`**, **`Stok Menipis = 2`** (`Mouse Wireless` 4/15 & `Powerbank 10000mAh` 8/12), **`Stok Habis = 2`** (`Adaptor Charger 65W` & `Kabel LAN Cat6`), dan badge lokasi menampilkan **`Gudang Utama`**.

---

## 4. Kelola Gudang (Read-Only Role Gudang)

- [ ] **Langkah & Tombol di UI:**
  1. Dari **`Persediaan`**, ketuk **`Kelola Gudang`**.
  2. Coba filter chip `Semua`, `Aktif`, `Nonaktif` dan kolom pencarian.
- **Efek di Isar (Lokal HP):**
  - Membaca `WarehouseLocal` (`deletedAt == null`), lalu menghitung `rackCount` dari `RackLocal` (`deletedAt == null`) dan `skuCount` unik dari `InventoryLocal` (`qtyStok > 0`).
  - Tidak ada perubahan `syncStatus` (tetap `'synced'`).
- **Efek di Supabase (Table Editor):**
  - Tidak ada perubahan pada `public.warehouses`.
- **Indikator Lulus:**
  - Muncul 3 gudang (`Gudang Utama`, `Cabang Selatan`, `Gudang Cadangan Timur`) tanpa tombol Tambah/Edit/Hapus/Tong Sampah.
  - Hitungan rak & SKU sesuai isi `inventory` & `racks` aktual (`Gudang Utama`: 4 rak, 8 SKU berstok > 0; `Cabang Selatan`: 2 rak, 3 SKU berstok > 0; `Gudang Cadangan Timur`: 0 rak, 0 SKU).

---

## 5. Daftar Pemasok (Read-Only Role Gudang)

- [ ] **Langkah & Tombol di UI:**
  1. Kembali ke **`Persediaan`** → ketuk **`Daftar Pemasok`**.
  2. Ketuk kartu **`PT Sinar Elektronik Nusantara`** untuk membuka bottom sheet **`Detail Pemasok`**.
  3. *(Opsional)* Uji filter `Aktif` / `Nonaktif`.
- **Efek di Isar (Lokal HP):**
  - Membaca `SupplierLocal` dan mencocokkan produk aktif dari `ProductLocal` (`supplier == namaPemasok`) untuk `skuCount` & daftar produk di sheet detail.
  - Tidak ada perubahan `syncStatus`.
- **Efek di Supabase (Table Editor):**
  - Tidak ada perubahan pada `public.suppliers`.
- **Indikator Lulus:**
  - 4 vendor elektronik tampil tanpa nomor telepon/email privat, serta status stok produk di bottom sheet sesuai saldo `InventoryLocal` terbaru.

---

## 6. Kelola Rak (CRUD + Delete Guard + Soft-Delete `deleted_at`)

### 6a. Uji Delete Guard (Rak Terpakai)
- [ ] **Langkah & Tombol di UI:**
  1. Dari **`Persediaan`** → ketuk **`Rak & Lokasi`**.
  2. Ketuk ikon hapus (tong sampah) pada **`Rak A-01 (Periferal & Aksesoris)`** (memiliki `usedSku > 0`).
- **Efek di Isar & Supabase:** Tidak ada perubahan.
- **Indikator Lulus:** Muncul dialog guard bahwa rak masih berisi SKU aktif dan tidak terhapus.

### 6b. Tambah Rak Baru
- [ ] **Langkah & Tombol di UI:**
  1. Ketuk **`Tambah`**.
  2. Isi Nama Rak: `Rak Z-99 Uji Sync`, Kode: `RAK-Z99`, Lokasi: `Gudang Utama`, Max SKU: `20`, Deskripsi: `Uji sync`.
  3. Ketuk tombol simpan pada modal.
- **Efek di Isar (Lokal HP):**
  - `RackLocal`: 1 baris baru dibuat (`syncStatus = 'pending_create'` → `'synced'` setelah push sukses), `deletedAt = null`.
  - `SyncQueueLocal`: baris `entityType = 'racks'`, `operation = 'create'` masuk lalu terhapus otomatis setelah berhasil di-push.
- **Efek di Supabase (Table Editor):**
  - `public.racks`: muncul baris baru dengan `kode_rak = 'RAK-Z99'`, `nama_rak = 'Rak Z-99 Uji Sync'`, `warehouse_id = 11111111-1111-4111-8111-000000000001`, `is_active = true`, `deleted_at = NULL`.
- **Indikator Lulus:** Baris `RAK-Z99` langsung terlihat di Supabase dan tetap ada setelah app ditutup & dibuka ulang.

### 6c. Edit & Toggle Aktif Rak
- [ ] **Langkah & Tombol di UI:**
  1. Ketuk tombol **`Edit`** pada `Rak Z-99 Uji Sync` → ubah nama menjadi `Rak Z-99 Revisi` → simpan.
  2. Ubah toggle **`Aktif`** menjadi nonaktif.
- **Efek di Isar (Lokal HP):**
  - `RackLocal`: `syncStatus = 'pending_update'` → `'synced'`, `namaRak = 'Rak Z-99 Revisi'`, `isActive = false`, `updatedAt` naik.
- **Efek di Supabase (Table Editor):**
  - `public.racks` (`kode_rak = 'RAK-Z99'`): kolom `nama_rak = 'Rak Z-99 Revisi'`, `is_active = false`, `updated_at` berubah.
- **Indikator Lulus:** Perubahan nama & `is_active` cocok 1:1 antara UI, Isar, dan Supabase.

### 6d. Hapus Rak Kosong (Soft-Delete di Belakang Layar)
- [ ] **Langkah & Tombol di UI:**
  1. Ketuk ikon hapus pada `Rak Z-99 Revisi` (`usedSku = 0`).
- **Efek di Isar (Lokal HP):**
  - `RackLocal`: baris **masih ada** dengan `deletedAt != null`, `isActive = false`, `syncStatus = 'pending_delete'` → `'synced'`. Tidak muncul lagi di UI karena query memfilter `deletedAtIsNull()`.
- **Efek di Supabase (Table Editor):**
  - `public.racks` (`kode_rak = 'RAK-Z99'`): baris **tidak hilang**, melainkan kolom **`deleted_at`** terisi timestamp UTC dan `is_active = false`.
- **Indikator Lulus:** Rak hilang dari layar aplikasi, tetapi masih ada di `public.racks` dengan `deleted_at` terisi.

---

## 7. Kategori Produk (CRUD + Delete Guard + Soft-Delete `deleted_at`)

### 7a. Uji Delete Guard (Kategori Terpakai)
- [ ] **Langkah & Tombol di UI:**
  1. Dari **`Persediaan`** → ketuk **`Kategori`**.
  2. Ketuk ikon hapus pada **`Audio & Multimedia`** (`itemCount > 0`).
- **Efek di Isar & Supabase:** Tidak ada perubahan.
- **Indikator Lulus:** Muncul dialog **`Kategori Tidak Dapat Dihapus`**.

### 7b. Tambah, Edit, Toggle Aktif & Hapus Kategori Kosong
- [ ] **Langkah & Tombol di UI:**
  1. Ketuk **`Tambah`** → isi Nama: `Kategori Uji Sync`, Tipe: `Barang`, Lokasi: `Gudang Utama`, Deskripsi: `Tes DB` → simpan.
  2. Edit nama menjadi `Kategori Uji Revisi` & toggle `isActive` → simpan.
  3. Hapus `Kategori Uji Revisi` (karena `itemCount = 0`).
- **Efek di Isar (Lokal HP):**
  - `CategoryLocal`: `syncStatus` bertransisi `pending_create` → `synced`, `pending_update` → `synced`, lalu saat hapus `pending_delete` → `synced` dengan `deletedAt != null` & `isActive = false`.
- **Efek di Supabase (Table Editor):**
  - `public.categories`: cek kolom `nama_kategori`, `tipe`, `location_scope`, `deskripsi`, `is_active`, `updated_at`, dan saat dihapus kolom **`deleted_at`** terisi timestamp UTC (baris tidak di-hard-delete).
- **Indikator Lulus:** Seluruh perubahan (termasuk `deleted_at` setelah hapus) tercatat di `public.categories`.

---

## 8. Stok Produk (Create, Read, Edit, Tong Sampah & Bebas Harga)

### 8a. Verifikasi Bebas Harga di UI & View Supabase
- [ ] **Langkah & Tombol di UI:**
  1. Dari **`Persediaan`** → ketuk **`Stok Produk`**.
  2. Ketuk **`Speaker Bluetooth Mini`** → periksa tab **`Detail`**.
- **Efek di Isar & Supabase:**
  - Pull produk berasal dari **`public.v_products_gudang`** (tanpa `harga_beli` & `harga_jual`).
  - Di `ProductLocal`, `hargaBeli = 0` dan `hargaJual = 0`.
- **Indikator Lulus:** Tidak ada baris `Harga Beli (HPP)` maupun `Harga Jual` di layar **`Detail Produk`**.

### 8b. Tambah Produk Baru (Menggunakan `default_rack`)
- [ ] **Langkah & Tombol di UI:**
  1. Kembali ke **`Stok Produk`** → ketuk **`Tambah`**.
  2. Isi: Nama `Adapter USB-C Uji`, SKU `ELK-UJI-99`, Barcode `8999999000999`, Kategori `Aksesoris Gadget`, Merek `VoltFast`, Satuan `Pcs`, Stok Minimum `5`.
  3. Pada **`Pemetaan Lokasi`**, biarkan **`Gudang Utama`** tercentang → isi `Stok Awal = 10`, `Kapasitas (Max) = 100`.
  4. Ketuk **`Simpan Produk Baru`**.
- **Efek di Isar (Lokal HP):**
  - `ProductLocal`: baris baru UUID v4 (`syncStatus = 'pending_create'` → `'synced'`, `deletedAt = null`).
  - `InventoryLocal`: baris baru untuk `Gudang Utama` memakai `default_rack` (`qtyStok = 10`, `maxCapacity = 100`, `syncStatus = 'pending_create'` → `'synced'`).
- **Efek di Supabase (Table Editor):**
  - `public.products`: baris `sku = 'ELK-UJI-99'`, `barcode = '8999999000999'`, `satuan = 'Pcs'`, `harga_beli = 0`, `harga_jual = 0`, `deleted_at = NULL`.
  - `public.inventory`: baris baru dengan `product_id` tersebut, `qty_stok = 10`, `max_capacity = 100`.
- **Indikator Lulus:** Produk tampil di **`Stok Produk`**, KPI `Total Produk` di tab **`Persediaan`** naik `10 → 11`, dan kedua tabel Supabase terisi.

### 8c. Edit Produk (Harga ERP Server Tidak Tertimpa)
- [ ] **Langkah & Tombol di UI:**
  1. Di Supabase Table Editor, catat nilai **`harga_beli`** & **`harga_jual`** milik **`Speaker Bluetooth Mini`** (`95000` & `145000`).
  2. Di aplikasi, buka **`Speaker Bluetooth Mini`** → ketuk **`Edit Informasi Produk`** → ubah sedikit deskripsinya → ketuk **`Simpan Perubahan`**.
- **Efek di Isar (Lokal HP):**
  - `ProductLocal`: `deskripsi` berubah, `syncStatus = 'pending_update'` → `'synced'`.
  - *(Catatan: Edit produk hanya meng-update `products`, tidak menambah/menghapus baris `inventory`.)*
- **Efek di Supabase (Table Editor):**
  - `public.products` (`sku = 'ELK-SPK-01'`): `deskripsi` berubah, `updated_at` naik, **sedangkan `harga_beli` tetap `95000` dan `harga_jual` tetap `145000`** karena payload write tidak menyertakan kolom harga.
- **Indikator Lulus:** Deskripsi berubah di server dan harga ERP lama tidak ter-reset ke `0`.

### 8d. Soft-Delete → Tong Sampah Produk → Pulihkan
- [ ] **Langkah & Tombol di UI:**
  1. Buka **`Adapter USB-C Uji`** → menu titik tiga (`⋮`) → **`Hapus ke Tong Sampah`**.
  2. Cek ikon Tong Sampah (`delete_outline`) di AppBar **`Stok Produk`** → pastikan **`Adapter USB-C Uji`** muncul.
  3. Cek Supabase terlebih dahulu, lalu ketuk **`Pulihkan`** pada **`Adapter USB-C Uji`**.
- **Efek di Isar (Lokal HP):**
  - Saat dihapus: `ProductLocal.deletedAt != null`, `isActive = false`, `syncStatus = 'pending_delete'` → `'synced'`.
  - Saat dipulihkan: `ProductLocal.deletedAt = null`, `isActive = true`, `syncStatus = 'pending_update'` → `'synced'`.
- **Efek di Supabase (Table Editor):**
  - Saat dihapus: `public.products` (`ELK-UJI-99`) → `deleted_at` terisi timestamp UTC & `is_active = false`.
  - Saat dipulihkan: `deleted_at = NULL` & `is_active = true`.
- **Indikator Lulus:** Produk berpindah mulus antara daftar aktif ↔ Tong Sampah dan kolom `deleted_at` di Supabase berubah sesuai.

### 8e. Hapus Permanen *(Opsional — uji FK Restrict)*
- [ ] **Langkah & Tombol di UI:**
  1. Hapus kembali **`Adapter USB-C Uji`** ke Tong Sampah → buka Tong Sampah → ketuk hapus permanen.
- **Efek di Isar & Supabase:**
  - `ProductLocal` dihapus dari Isar; `SyncQueueLocal` mengantrekan `operation = 'hard_delete'` (`DELETE FROM public.products`).
  - **Perhatian FK Guard:** Karena `ELK-UJI-99` sudah punya baris di `public.inventory` (`ON DELETE RESTRICT` pada `inventory.product_id`), Supabase akan menolak `hard_delete` tersebut sehingga item antrean masuk status `'failed'` di `SyncQueueLocal` (aman secara integritas referensial!). Untuk tes penghapusan permanen yang sukses, uji pada produk uji yang belum punya baris `inventory`/`inventory_logs` atau hapus baris `inventory`-nya dulu di Supabase.
- **Indikator Lulus:** Tidak ada data histori/stok yang rusak karena FK `ON DELETE RESTRICT` aktif.

---

## 9. Penyesuaian Stok Manual (`apply_stock_mutation` + Riwayat Kartu Stok)

- [ ] **Langkah & Tombol di UI:**
  1. Buka **`Speaker Bluetooth Mini`** (`ELK-SPK-01`) → tab **`Stok`**.
  2. Catat saldo **`Gudang Utama`** (awal `45 Unit`).
  3. Ketuk **`Sesuaikan`** → pilih **`+ Tambah`**, jumlah `5`, catatan `Tes RPC Tahap 1` → ketuk **`Simpan Perubahan`**.
  4. Pindah ke tab **`Riwayat`**.
- **Efek di Isar (Lokal HP):**
  - `InventoryLocal` (`Gudang Utama`, `ELK-SPK-01`): `qtyStok` berubah `45 → 50`, `syncStatus = 'pending_update'` → `'synced'`.
  - `InventoryLogLocal`: 1 baris baru dengan `id` = UUID `logId`, `mutationCategory = 'Penyesuaian'`, `tipeMutasi = 'penyesuaian_manual'`, `qtySebelum = 45`, `qtyPerubahan = 5`, `qtySaldoAkhir = 50`, `catatan = 'Tes RPC Tahap 1'`, `syncStatus = 'pending_create'` → `'synced'`.
- **Efek di Supabase (Table Editor):**
  - RPC **`public.apply_stock_mutation`** dipanggil langsung dengan parameter `p_log_id = logId`.
  - `public.inventory`: saldo `ELK-SPK-01` di `Gudang Utama` (`RAK-A02`) menjadi **`50`**.
  - `public.inventory_logs`: muncul 1 baris baru dengan `id = logId`, `qty_sebelum = 45`, `qty_perubahan = 5`, `qty_saldo_akhir = 50`, `officer_id` sesuai petugas login, `catatan = 'Tes RPC Tahap 1'`.
- **Indikator Lulus:**
  - Saldo di UI, Isar, dan `public.inventory` sama-sama **`50`**.
  - Riwayat muncul di tab **`Riwayat`** dan bertahan setelah aplikasi ditutup & dibuka kembali.
  - *(Opsional uji pembersihan: sesuaikan balik `− Kurangi` `5` agar stok kembali ke `45`.)*

---

## 10. Ubah Profil & Ubah Kata Sandi

### 10a. Perbarui Profil
- [ ] **Langkah & Tombol di UI:**
  1. Buka tab **`Profil`** → perluas **`Perbarui Profil`**.
  2. Ubah **`Nama Lengkap`** (mis. `Rhiki Sulistiyo (Tes)`) → ketuk **`Simpan`**.
- **Efek di Isar (Lokal HP):**
  - `OfficerProfileLocal`: `namaLengkap` berubah, `syncStatus = 'pending_update'` → `'synced'`.
  - `AuthSessionLocal`: `email` diperbarui.
- **Efek di Supabase (Table Editor):**
  - `public.warehouse_officers`: kolom `nama_lengkap` & `email` diperbarui. *(Catatan: mengubah email di sini hanya mengubah tabel `warehouse_officers`, **bukan** `auth.users.email`.)*
- **Indikator Lulus:** Nama baru tampil di hero banner dan tersimpan di `public.warehouse_officers` *(setelah cek, kembalikan nama semula)*.

### 10b. Ubah Kata Sandi *(Memerlukan Koneksi Online)*
- [ ] **Langkah & Tombol di UI:**
  1. Perluas **`Ubah Kata Sandi`**.
  2. Pastikan bar kekuatan password berubah (`Sangat Lemah` → `Cukup` → `Kuat`) saat mengetik password memenuhi 4 syarat (≥8 karakter, huruf besar/kecil, angka, simbol).
  3. *(Opsional)* Uji simpan dengan password baru lalu catat password tersebut untuk login ulang di langkah 12.
- **Efek di Supabase:** Memanggil `supabase.auth.updateUser(UserAttributes(password: ...))` pada **Authentication → Users** (tidak disimpan di Isar).
- **Indikator Lulus:** Snackbar **`Kata Sandi Diperbarui`** muncul tanpa error `AuthException`.

---

## 11. Tes Mode Offline-First & Idempotensi Retry

- [ ] **Langkah & Tombol di UI:**
  1. Aktifkan **Mode Pesawat** di HP (atau matikan Wi-Fi + Data Seluler, lalu cek juga switch di **`Profil → Sinkronisasi Offline`** menunjukkan **`Mode Offline (Isar)`**).
  2. Buka **`Persediaan → Kategori`** → tambah kategori baru `Kategori Offline Test` (`Barang`).
  3. Buka **`Persediaan → Stok Produk → Speaker Bluetooth Mini → tab Stok`** → ketuk **`Sesuaikan`**, pilih **`+ Tambah`**, jumlah `2`, catatan `Tes offline RPC`.
  4. Kembali ke tab **`Profil`**.
  5. **Periksa kondisi offline** di Isar Inspector terlebih dahulu!
  6. Nyalakan kembali Wi-Fi / Data Seluler di HP (atau ketuk **`Sinkronkan Sekarang`** di **`Profil`**).
- **Efek di Isar (Lokal HP):**
  - **Saat Offline:**
    - `CategoryLocal` (`Kategori Offline Test`): `syncStatus = 'pending_create'`.
    - `InventoryLocal` & `InventoryLogLocal`: `qtyStok` langsung bertambah `+2` secara lokal, `syncStatus = 'pending_update'` / `'pending_create'`.
    - `SyncQueueLocal`: berisi **2 baris** (`status = 'pending'`):
      1. `entityType = 'categories'`, `operation = 'create'`
      2. `entityType = 'inventory_logs'`, `operation = 'rpc_stock_mutation'` (menyimpan **`p_log_id`** UUID di `payloadJson`).
    - Tab **`Profil`** menampilkan badge **`Tertunda`** (`2 antrean`).
  - **Setelah Online & Sync:**
    - `SyncEngine` otomatis mendorong antrean FIFO saat `connectivity_plus` mendeteksi jaringan kembali (atau saat **`Sinkronkan Sekarang`** ditekan).
    - Baris `SyncQueueLocal` terhapus (`pendingCount = 0`).
    - `CategoryLocal`, `InventoryLocal`, `InventoryLogLocal` berubah menjadi `syncStatus = 'synced'`.
- **Efek di Supabase (Table Editor):**
  - `public.categories`: muncul `Kategori Offline Test`.
  - `public.inventory`: saldo `ELK-SPK-01` bertambah **tepat `+2`** (tidak dobel).
  - `public.inventory_logs`: muncul **tepat 1 baris** dengan `catatan = 'Tes offline RPC'` dan `id = p_log_id`.
- **Indikator Lulus:**
  - Mutasi tetap berjalan mulus tanpa internet, angka antrean di Profil naik `0 → 2`, lalu otomatis turun kembali ke `0` saat online dan **tidak terjadi duplikasi saldo** di Supabase (idempotensi `p_log_id` bekerja).
  - *(Opsional uji pembersihan: hapus `Kategori Offline Test` dan kurangi kembali stok `−2`.)*

---

## 12. Logout

- [ ] **Langkah & Tombol di UI:**
  1. Di tab **`Profil`**, gulir ke bawah lalu ketuk **`Keluar dari Akun`**.
- **Efek di Isar (Lokal HP):**
  - `AuthSessionLocal` (singleton `isarId = 0`) dihapus.
  - Cache master data lokal tetap aman di perangkat.
- **Efek di Supabase:**
  - `supabase.auth.signOut()` mengakhiri sesi token JWT aktif.
- **Indikator Lulus:** Aplikasi kembali ke halaman **`Masuk Akun Gudang`**, dan saat login ulang dengan akun yang sama, seluruh data tersinkron kembali dengan normal.

---

## 13. Tahap 3A — Verifikasi Beranda, Tugas WMS, dan Notifikasi

### 13a. Beranda (`HomeController` & `HomeView`)
- [ ] **Langkah & Tombol di UI:**
  1. Buka tab **`Beranda`**, lalu tarik layar ke bawah (*pull-to-refresh*).
  2. Periksa badge gudang aktif, kartu KPI **`SKU AKTIF`**, **`PACKING`**, **`PR AKTIF`**, kartu statistik **`Tugas WMS`**, dan jumlah **`Item Butuh Re-Stock`**.
  3. Ketuk salah satu baris pada **`Peringatan Stok Rendah`** (mis. `Mouse Wireless` atau `Adaptor Charger 65W`).
- **Efek di Isar (Lokal HP):**
  - Membaca langsung `ProductLocal` (`deletedAt == null`), `InventoryLocal`, `SalesInvoiceLocal`, `PurchaseRequestLocal`, `WmsTaskLocal`, dan `NotificationLocal`.
  - Ketuk baris peringatan memanggil `StokProdukController.openDetailSafely(...)` sehingga aman meski tab Persediaan belum pernah dibuka.
- **Indikator Lulus:**
  - Seluruh angka cocok dengan isi database lokal/Supabase, tidak ada lagi angka hardcoded `10 Item Butuh Re-Stock`.
  - Baris peringatan stok rendah langsung membuka **`Detail Produk`** item yang sesuai.

### 13b. Tugas WMS (`wms_tasks` & `wms_task_items`)
- [ ] **Langkah & Tombol di UI:**
  1. Dari **`Beranda`**, ketuk **`Semua Tugas`** (pastikan tidak ada tombol tambah tugas baru — Role Gudang hanya mengeksekusi tugas dari Admin/Manager).
  2. Buka tugas **`TRF-261019-001`** (`Sedang Diproses`, `RAK-A01` Gudang Utama → `RAK-D01` Cabang Selatan, 24 Unit Keyboard Mekanikal) atau **`TRF-261019-002`** (`Menunggu` → otomatis berubah ke `Sedang Diproses`).
  3. Catat saldo awal rak asal & rak tujuan di Supabase (`public.inventory`).
  4. Uji scan barcode untuk menambah `qty_diproses` / `kemajuan_persen`, lalu tekan **`Selesai!`**.
  5. Pastikan tugas yang sudah **`Selesai`** tidak bisa diselesaikan ulang.
- **Efek di Isar (Lokal HP):**
  - Saat mulai: `WmsTaskLocal.status = 'sedang_diproses'`, `startedAt` terisi.
  - Saat scan progres: `items[i].qtyDiproses` & `kemajuanPersen` terbarui.
  - Saat selesai: `status = 'selesai'`, `kemajuanPersen = 100`, `finishedAt` terisi; `InventoryLocal` & `InventoryLogLocal` mencatat mutasi berpasangan **`transfer_keluar`** (`-qty` di rak asal) dan **`transfer_masuk`** (`+qty` di rak tujuan) dengan `warehouse_id` masing-masing dari `RackLocal`.
- **Efek di Supabase (Table Editor):**
  - Urutan push FK terjaga: **`public.wms_tasks`** diperbarui lebih dulu, lalu **`public.wms_task_items`**.
  - **`public.inventory`** & **`public.inventory_logs`**:
    - Untuk **`TRF`** / **`PUT` dengan `rack_asal_id != null`**: 2 baris log idempoten (`p_log_id` UUID unik) yaitu `transfer_keluar` (`-qty`) di gudang rak asal dan `transfer_masuk` (`+qty`) di gudang rak tujuan.
    - Untuk **`PUT` dengan `rack_asal_id == null`**: 1 baris log `transfer_masuk` (`+qty`) di gudang rak tujuan.
- **Indikator Lulus:**
  - Saldo lintas gudang (`Gudang Utama` vs `Cabang Selatan`) berpindah tepat sejumlah `qty_diminta` tanpa duplikasi, dan KPI di `Beranda` + `Persediaan` + `Stok Produk` langsung ikut berubah.

### 13c. Notifikasi (`notifications`)
- [ ] **Langkah & Tombol di UI:**
  1. Periksa angka badge lonceng di **`Beranda`** & **`Aktivitas`** (harus sama dengan jumlah baris `is_read = false`).
  2. Ketuk ikon lonceng → ketuk salah satu item belum terbaca (mis. **`Peringatan: Stok Mouse Wireless Menipis!`**) → ketuk tombol aksinya (**`Cek Stok & Ajukan Restok`**).
  3. Uji juga item bertipe **`packing`**, **`purchase_grn`**, dan **`transfer_task`**.
  4. Kembali ke **`Notifikasi`** → ketuk **`Tandai Semua Dibaca`**.
- **Efek di Isar & Supabase:**
  - `NotificationLocal.isRead` berubah menjadi `true` dan langsung di-push (`UPDATE public.notifications SET is_read = true`).
  - `low_stock_alert` membuka `DetailProdukView` (fallback `StokProdukView`), `packing` membuka Aktivitas Penjualan, `purchase_grn` membuka Aktivitas Pembelian, dan `transfer_task` membuka `Tugas WMS`.
- **Indikator Lulus:**
  - Angka badge lonceng turun secara reaktif saat item dibaca dan hilang total saat **`Tandai Semua Dibaca`**.
  - Status `is_read = true` tetap bertahan setelah pull ulang dari Supabase.

---

## 14. Tahap 3B — Verifikasi Stok Opname & Laporan/Kartu Stok

### 14a. Stok Opname (`stock_opnames` & `opname_items` + Mutasi Idempoten)
- [ ] **Langkah & Tombol di UI:**
  1. Buka tab **`Persediaan`** → ketuk **`Stok Opname`**, lalu tarik layar ke bawah (*pull-to-refresh*).
  2. Pada kartu **`Hitung Stok Langsung`**, pilih tanggal lewat DatePicker, pilih **`Gudang Utama`**, biarkan filter kategori/merek **`Semua`**, lalu ketuk **`Mulai Sesi Perhitungan`**.
  3. Di halaman **`Sesi Perhitungan Stok`**, ubah `Stok Fisik` **1 item** (mis. `+1` untuk uji `opname_surplus` atau `-1` untuk uji `opname_susut`), sementara item lain dibiarkan sesuai (`selisih = 0`).
  4. Ketuk **`Selesaikan & Sesuaikan`** (tombol terkunci menjadi **`Menyimpan...`** saat proses berjalan agar tidak terjadi double-submit).
  5. Pastikan sesi yang sudah berstatus **`Selesai`** hanya menampilkan tombol **`Detail`** (berita acara tanpa nilai Rupiah) dan tidak dapat disesuaikan ulang.
- **Efek di Isar (Lokal HP):**
  - Saat mulai: `StockOpnameLocal` dibuat (`status = 'menghitung'`, `syncStatus = 'pending_create'` → `'synced'`) beserta `OpnameItemEmbed`.
  - Saat mengubah qty `+`/`-`: draft `qtyFisik`, `totalItemSurplus`, dan `totalItemSusut` langsung tersimpan di `StockOpnameLocal`.
  - Saat selesai: `StockOpnameLocal.status = 'selesai'`, `completedAt` terisi. Khusus item berselisih (`selisih != 0`), `InventoryLocal.qtyStok` diperbarui dan 1 baris `InventoryLogLocal` dibuat (`tipeMutasi = 'opname_surplus'` atau `'opname_susut'`).
- **Efek di Supabase (Table Editor):**
  - Urutan push FK terjaga: **`public.stock_opnames`** (header) di-upsert/update lebih dulu, baru **`public.opname_items`** (detail item).
  - RPC **`public.apply_stock_mutation`** dipanggil **hanya** untuk item dengan `selisih != 0` memakai `p_log_id` UUID idempoten (`opname_surplus` / `opname_susut`), sehingga **`public.inventory`** dan **`public.inventory_logs`** bertambah/berkurang tepat satu kali.
- **Indikator Lulus:**
  - Tidak ada tampilan nominal Rupiah pada kartu riwayat, sesi hitung, maupun modal **`Detail Opname`**.
  - Saldo produk berselisih langsung berubah sama di `Stok Produk`, `Persediaan`, `Isar`, dan `public.inventory`.
  - Guard `isSubmitting` & status `selesai` mencegah eksekusi ganda.

### 14b. Laporan Umur Persediaan (`stock_batches`)
- [ ] **Langkah & Tombol di UI:**
  1. Dari tab **`Persediaan`** → ketuk **`Laporan & Kartu Stok`** → pastikan aktif di tab **`Umur Persediaan`**.
  2. Tarik layar ke bawah (*pull-to-refresh*), lalu periksa 3 kartu KPI (**`Total SKU`**, **`Total Kuantitas`**, **`Stok Mengendap > 90 Hari`**).
  3. Periksa grid umur barang (`0-30`, `31-60`, `61-90`, dan `> 90 HARI (MENGENDAP)`), lalu coba filter lokasi & kategori.
- **Efek di Isar (Lokal HP):**
  - Membaca live dari `StockBatchLocal` (tarikan `public.stock_batches`) dengan fallback `InventoryLocal.updatedAt` bila suatu produk belum memiliki record batch.
- **Efek di Supabase (Table Editor):**
  - Hanya `SELECT` delta dari **`public.stock_batches`** (sesuai `seed_demo.sql`, terdapat batch berumur `> 90 hari` sehingga KPI **`Stok Mengendap`** tidak `0`).
- **Indikator Lulus:**
  - Seluruh kartu bebas dari nilai Rupiah dan menampilkan bucket umur sesuai `received_at` di `public.stock_batches`.

### 14c. Pergerakan Barang & Detail Kartu Stok (`inventory_logs`)
- [ ] **Langkah & Tombol di UI:**
  1. Pindah ke tab **`Pergerakan Barang`**, lalu ubah dropdown periode (`Bulan Ini` / `7 Hari Terakhir` / `Hari Ini`).
  2. Ketuk salah satu kartu produk atau tautan **`Lihat Kartu Stok >`** (bisa dari tab **`Umur Persediaan`** maupun **`Pergerakan Barang`**).
- **Efek di Isar (Lokal HP):**
  - Membaca live dari `InventoryLogLocal` (tarikan `public.inventory_logs`) dan `InventoryLocal`, termasuk mutasi opname yang baru dibuat di langkah `14a`.
- **Efek di Supabase (Table Editor):**
  - Hanya `SELECT` delta dari **`public.inventory_logs`** (kolom waktu `created_at`).
- **Indikator Lulus:**
  - Saldo Awal + Total Masuk − Total Keluar = Saldo Akhir cocok dengan stok aktual, dan baris mutasi terbaru (termasuk `opname_surplus` / `opname_susut`) muncul kronologis beserta nama petugas.

---

## Status Integrasi 25 Tabel Skema (`schema.sql`)

Seluruh **25 tabel dasar** di [schema.sql](file:///d:/Kuliah/SEMESTER_7/KPI%20JOSJIS/ProjectMagang/application_magang/supabase/schema.sql) kini sudah terhubung ke Isar Offline-First dan `SyncEngine`:

- **Tahap 1 (Master & Stok):** `warehouses`, `racks`, `categories`, `suppliers`, `warehouse_officers`, `products` (via `v_products_gudang`), `inventory`, `inventory_logs` (+ RPC `apply_stock_mutation`).
- **Tahap 2 (Siklus Penjualan & Pembelian):** `invoices`, `invoice_items`, `packings`, `packing_items`, `delivery_orders`, `proof_of_deliveries`, `purchase_requests`, `pr_items`, `goods_receipt_notes`, `grn_items`, `grn_corrections`.
- **Tahap 3 (Ops, Laporan, Beranda, Tugas & Notifikasi):** `stock_batches`, `stock_opnames`, `opname_items`, `wms_tasks`, `wms_task_items`, `notifications`.

> **Integrasi Cloud Tambahan:**
> - **Supabase Storage:** `product-images`, `avatars`, dan `pod-evidences` sudah terintegrasi melalui helper terpusat `SupabaseService.uploadLocalImage` & `SyncEngine`.
> - **Belum terhubung ke Cloud:** alur `Lupa Kata Sandi` (`resetPasswordForEmail` / `verifyOTP`).
