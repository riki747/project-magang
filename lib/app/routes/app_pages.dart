import 'package:get/get.dart';

import '../modules/aktivitas/bindings/aktivitas_binding.dart';
import '../modules/aktivitas/siklus_pembelian/bindings/siklus_pembelian_binding.dart';
import '../modules/aktivitas/siklus_pembelian/views/buat_grn_view.dart';
import '../modules/aktivitas/siklus_pembelian/views/buat_pr_view.dart';
import '../modules/aktivitas/siklus_pembelian/views/detail_grn_view.dart';
import '../modules/aktivitas/siklus_pembelian/views/detail_pr_view.dart';
import '../modules/aktivitas/siklus_penjualan/bindings/siklus_penjualan_binding.dart';
import '../modules/aktivitas/siklus_penjualan/views/buat_surat_jalan_view.dart';
import '../modules/aktivitas/siklus_penjualan/views/detail_pengepakan_view.dart';
import '../modules/aktivitas/siklus_penjualan/views/detail_surat_jalan_view.dart';
import '../modules/aktivitas/siklus_penjualan/views/proses_pengepakan_view.dart';
import '../modules/aktivitas/views/aktivitas_view.dart';
import '../modules/auth/forgot_password/bindings/forgot_password_binding.dart';
import '../modules/auth/forgot_password/views/forgot_password_view.dart';
import '../modules/auth/login/bindings/login_binding.dart';
import '../modules/auth/login/views/login_view.dart';
import '../modules/auth/splash/bindings/splash_binding.dart';
import '../modules/auth/splash/views/splash_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/tugas_wms/bindings/tugas_wms_binding.dart';
import '../modules/home/tugas_wms/views/detail_tugas_wms_view.dart';
import '../modules/home/tugas_wms/views/tugas_wms_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/notifikasi/bindings/notifikasi_binding.dart';
import '../modules/notifikasi/views/notifikasi_view.dart';
import '../modules/persediaan/bindings/persediaan_binding.dart';
import '../modules/persediaan/gudang/bindings/gudang_binding.dart';
import '../modules/persediaan/gudang/views/gudang_view.dart';
import '../modules/persediaan/kategori/bindings/kategori_binding.dart';
import '../modules/persediaan/kategori/views/kategori_view.dart';
import '../modules/persediaan/laporan_stok/bindings/laporan_stok_binding.dart';
import '../modules/persediaan/laporan_stok/views/laporan_stok_view.dart';
import '../modules/persediaan/pemasok/bindings/pemasok_binding.dart';
import '../modules/persediaan/pemasok/views/pemasok_view.dart';
import '../modules/persediaan/rak/bindings/rak_binding.dart';
import '../modules/persediaan/rak/views/rak_view.dart';
import '../modules/persediaan/stok_opname/bindings/stok_opname_binding.dart';
import '../modules/persediaan/stok_opname/views/sesi_opname_view.dart';
import '../modules/persediaan/stok_opname/views/stok_opname_view.dart';
import '../modules/persediaan/stok_produk/bindings/stok_produk_binding.dart';
import '../modules/persediaan/stok_produk/views/detail_produk_view.dart';
import '../modules/persediaan/stok_produk/views/form_produk_view.dart';
import '../modules/persediaan/stok_produk/views/recovery_produk_view.dart';
import '../modules/persediaan/stok_produk/views/stok_produk_view.dart';
import '../modules/persediaan/views/persediaan_view.dart';
import '../modules/profil/bindings/profil_binding.dart';
import '../modules/profil/views/profil_view.dart';
import '../modules/profil/views/sinkronisasi_view.dart';
import '../modules/scanner/views/barcode_scanner_view.dart';

part 'app_routes.dart';

/// ============================================================================
/// APP PAGES - Konfigurasi Route GetX StockMaster WMS
/// ============================================================================
/// Menggunakan transisi `Transition.noTransition` pada 4 Parent Tab Navbar
/// (Home, Aktivitas, Persediaan, Profil) agar perpindahan tab terasa instan.
/// ============================================================================
class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: AuthSplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: _Paths.TUGAS_WMS,
      page: () => const TugasWmsView(),
      binding: TugasWmsBinding(),
    ),
    GetPage(
      name: _Paths.DETAIL_TUGAS_WMS,
      page: () => const DetailTugasWmsView(),
      binding: TugasWmsBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFIKASI,
      page: () => const NotifikasiView(),
      binding: NotifikasiBinding(),
    ),
    GetPage(
      name: _Paths.SCAN_BARCODE,
      page: () => const BarcodeScannerView(),
    ),
    GetPage(
      name: _Paths.AKTIVITAS,
      page: () => const AktivitasView(),
      binding: AktivitasBinding(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: _Paths.PROSES_PENGEPAKAN,
      page: () => const ProsesPengepakanView(),
      binding: SiklusPenjualanBinding(),
    ),
    GetPage(
      name: _Paths.DETAIL_PENGEPAKAN,
      page: () => const DetailPengepakanView(),
      binding: SiklusPenjualanBinding(),
    ),
    GetPage(
      name: _Paths.BUAT_SURAT_JALAN,
      page: () => const BuatSuratJalanView(),
      binding: SiklusPenjualanBinding(),
    ),
    GetPage(
      name: _Paths.DETAIL_SURAT_JALAN,
      page: () => const DetailSuratJalanView(),
      binding: SiklusPenjualanBinding(),
    ),
    GetPage(
      name: _Paths.BUAT_PR,
      page: () => const BuatPrView(),
      binding: SiklusPembelianBinding(),
    ),
    GetPage(
      name: _Paths.DETAIL_PR,
      page: () => const DetailPrView(),
      binding: SiklusPembelianBinding(),
    ),
    GetPage(
      name: _Paths.BUAT_GRN,
      page: () => const BuatGrnView(),
      binding: SiklusPembelianBinding(),
    ),
    GetPage(
      name: _Paths.DETAIL_GRN,
      page: () => const DetailGrnView(),
      binding: SiklusPembelianBinding(),
    ),
    GetPage(
      name: _Paths.PERSEDIAAN,
      page: () => const PersediaanView(),
      binding: PersediaanBinding(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: _Paths.STOK_PRODUK,
      page: () => const StokProdukView(),
      binding: StokProdukBinding(),
    ),
    GetPage(
      name: _Paths.RECOVERY_PRODUK,
      page: () => const RecoveryProdukView(),
      binding: StokProdukBinding(),
    ),
    GetPage(
      name: _Paths.FORM_PRODUK,
      page: () => const FormProdukView(),
      binding: StokProdukBinding(),
    ),
    GetPage(
      name: _Paths.DETAIL_PRODUK,
      page: () => const DetailProdukView(),
      binding: StokProdukBinding(),
    ),
    GetPage(
      name: _Paths.KELOLA_RAK,
      page: () => const RakView(),
      binding: RakBinding(),
    ),
    GetPage(
      name: _Paths.KELOLA_GUDANG,
      page: () => const GudangView(),
      binding: GudangBinding(),
    ),
    GetPage(
      name: _Paths.KELOLA_KATEGORI,
      page: () => const KategoriView(),
      binding: KategoriBinding(),
    ),
    GetPage(
      name: _Paths.DAFTAR_PEMASOK,
      page: () => const PemasokView(),
      binding: PemasokBinding(),
    ),
    GetPage(
      name: _Paths.LAPORAN_STOK,
      page: () => const LaporanStokView(),
      binding: LaporanStokBinding(),
    ),
    GetPage(
      name: _Paths.STOK_OPNAME,
      page: () => const StokOpnameView(),
      binding: StokOpnameBinding(),
    ),
    GetPage(
      name: _Paths.SESI_OPNAME,
      page: () => const SesiOpnameView(),
      binding: StokOpnameBinding(),
    ),
    GetPage(
      name: _Paths.PROFIL,
      page: () => const ProfilView(),
      binding: ProfilBinding(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: _Paths.SINKRONISASI_OFFLINE,
      page: () => const SinkronisasiView(),
      binding: ProfilBinding(),
    ),
  ];
}
