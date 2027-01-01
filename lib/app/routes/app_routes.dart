part of 'app_pages.dart';
// DO NOT EDIT. This is code generated via package:get_cli/get_cli.dart

abstract class Routes {
  Routes._();
  static const HOME = _Paths.HOME;
  static const TUGAS_WMS = _Paths.TUGAS_WMS;
  static const DETAIL_TUGAS_WMS = _Paths.DETAIL_TUGAS_WMS;
  static const NOTIFIKASI = _Paths.NOTIFIKASI;
  static const SCAN_BARCODE = _Paths.SCAN_BARCODE;
  static const SPLASH = _Paths.SPLASH;
  static const LOGIN = _Paths.LOGIN;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;

  // Parent Routes Bottom Navbar (Modul Gudang)
  static const AKTIVITAS = _Paths.AKTIVITAS;
  static const PERSEDIAAN = _Paths.PERSEDIAAN;
  static const PROFIL = _Paths.PROFIL;
  static const SINKRONISASI_OFFLINE = _Paths.SINKRONISASI_OFFLINE;

  // Child Routes Modul Persediaan -> Stok Produk
  static const STOK_PRODUK = _Paths.STOK_PRODUK;
  static const RECOVERY_PRODUK = _Paths.RECOVERY_PRODUK;
  static const FORM_PRODUK = _Paths.FORM_PRODUK;
  static const DETAIL_PRODUK = _Paths.DETAIL_PRODUK;

  // Child Routes Modul Persediaan -> Kelola Rak & Lokasi (Delete Guard tanpa Tong Sampah)
  static const KELOLA_RAK = _Paths.KELOLA_RAK;

  // Child Routes Modul Persediaan -> Kelola Gudang (Read-Only Role Gudang)
  static const KELOLA_GUDANG = _Paths.KELOLA_GUDANG;

  // Child Routes Modul Persediaan -> Kategori Produk (Delete Guard tanpa Tong Sampah)
  static const KELOLA_KATEGORI = _Paths.KELOLA_KATEGORI;

  // Child Routes Modul Persediaan -> Daftar Pemasok (Read-Only Gudang)
  static const DAFTAR_PEMASOK = _Paths.DAFTAR_PEMASOK;

  // Child Routes Modul Persediaan -> Laporan & Kartu Stok
  static const LAPORAN_STOK = _Paths.LAPORAN_STOK;

  // Child Routes Modul Persediaan -> Stok Opname
  static const STOK_OPNAME = _Paths.STOK_OPNAME;
  static const SESI_OPNAME = _Paths.SESI_OPNAME;

  // Child Routes Modul Aktivitas -> Siklus Penjualan (4-Step Tracking)
  static const PROSES_PENGEPAKAN = _Paths.PROSES_PENGEPAKAN;
  static const DETAIL_PENGEPAKAN = _Paths.DETAIL_PENGEPAKAN;
  static const BUAT_SURAT_JALAN = _Paths.BUAT_SURAT_JALAN;
  static const DETAIL_SURAT_JALAN = _Paths.DETAIL_SURAT_JALAN;

  // Child Routes Modul Aktivitas -> Siklus Pembelian (4-Step Tracking + Koreksi GRN)
  static const BUAT_PR = _Paths.BUAT_PR;
  static const DETAIL_PR = _Paths.DETAIL_PR;
  static const BUAT_GRN = _Paths.BUAT_GRN;
  static const DETAIL_GRN = _Paths.DETAIL_GRN;
}

abstract class _Paths {
  _Paths._();
  static const HOME = '/home';
  static const TUGAS_WMS = '/home/tugas-wms';
  static const DETAIL_TUGAS_WMS = '/home/detail-tugas-wms';
  static const NOTIFIKASI = '/notifikasi';
  static const SCAN_BARCODE = '/scan-barcode';
  static const SPLASH = '/splash';
  static const LOGIN = '/login';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const AKTIVITAS = '/aktivitas';
  static const PERSEDIAAN = '/persediaan';
  static const PROFIL = '/profil';
  static const SINKRONISASI_OFFLINE = '/profil/sinkronisasi-offline';
  static const STOK_PRODUK = '/persediaan/stok-produk';
  static const RECOVERY_PRODUK = '/persediaan/recovery-produk';
  static const FORM_PRODUK = '/persediaan/form-produk';
  static const DETAIL_PRODUK = '/persediaan/detail-produk';
  static const KELOLA_RAK = '/persediaan/kelola-rak';
  static const KELOLA_GUDANG = '/persediaan/kelola-gudang';
  static const KELOLA_KATEGORI = '/persediaan/kelola-kategori';
  static const DAFTAR_PEMASOK = '/persediaan/daftar-pemasok';
  static const LAPORAN_STOK = '/persediaan/laporan-stok';
  static const STOK_OPNAME = '/persediaan/stok-opname';
  static const SESI_OPNAME = '/persediaan/sesi-opname';
  static const PROSES_PENGEPAKAN = '/aktivitas/proses-pengepakan';
  static const DETAIL_PENGEPAKAN = '/aktivitas/detail-pengepakan';
  static const BUAT_SURAT_JALAN = '/aktivitas/buat-surat-jalan';
  static const DETAIL_SURAT_JALAN = '/aktivitas/detail-surat-jalan';
  static const BUAT_PR = '/aktivitas/buat-pr';
  static const DETAIL_PR = '/aktivitas/detail-pr';
  static const BUAT_GRN = '/aktivitas/buat-grn';
  static const DETAIL_GRN = '/aktivitas/detail-grn';
}
