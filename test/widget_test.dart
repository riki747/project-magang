import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:application_magang/app/modules/aktivitas/siklus_penjualan/controllers/siklus_penjualan_controller.dart';
import 'package:application_magang/app/modules/theme/theme_service.dart';
import 'package:application_magang/app/routes/app_pages.dart';
import 'package:application_magang/app/widgets/wms_ui.dart';

void main() {
  testWidgets(
      'StockMaster WMS full UI flow & Stok Produk child views smoke test',
      (WidgetTester tester) async {
    Get.testMode = true;
    Get.put(ThemeService(), permanent: true);

    await tester.pumpWidget(
      GetMaterialApp(
        theme: ThemeService.to.lightTheme,
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
      ),
    );

    // 1. Splash -> Login -> Beranda
    await tester.pump(const Duration(milliseconds: 2600));
    await tester.pumpAndSettle();

    await tester.enterText(
        find.byType(TextField).at(0), 'rhiki@stockmaster.com');
    await tester.enterText(find.byType(TextField).at(1), '123456');
    await tester.pump();
    await tester.ensureVisible(find.text('Masuk ke Sistem'));
    await tester.tap(find.text('Masuk ke Sistem'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('WMS StockMaster'), findsOneWidget);

    // 2. Navbar -> Persediaan -> Stok Produk
    await tester.tap(find.text('Persediaan'));
    await tester.pumpAndSettle();
    expect(find.text('Kelola Persediaan'), findsOneWidget);

    await tester.tap(find.text('Stok Produk'));
    await tester.pumpAndSettle();
    expect(find.text('Speaker Bluetooth Mini'), findsOneWidget);

    // 3. Recovery Produk (Tong Sampah Produk - hanya Pulihkan, tanpa Hapus Permanen)
    await tester.tap(find.byIcon(Icons.delete_outline_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Tong Sampah Produk'), findsOneWidget);
    expect(find.text('Kabel Audio AUX 1m'), findsOneWidget);
    expect(find.byIcon(Icons.replay_rounded), findsWidgets);
    expect(find.byIcon(Icons.delete_forever_outlined), findsNothing);

    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    // 4. Form Produk (Create) - Foto Produk (Kamera & Galeri) + Scan Barcode
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Produk Baru'), findsOneWidget);
    expect(find.text('Foto Produk'), findsOneWidget);
    expect(find.text('Kamera'), findsOneWidget);
    expect(find.text('Galeri'), findsOneWidget);
    expect(find.byTooltip('Scan Barcode Produk'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    // 5. Detail Produk (tanpa HPP/Harga Jual di UI Gudang + 4 Tabs)
    await tester.tap(find.text('Speaker Bluetooth Mini'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Informasi Umum'), findsOneWidget);
    expect(find.text('Harga Beli (HPP)'), findsNothing);
    expect(find.text('Harga Jual'), findsNothing);
    expect(find.text('Distribusi & Status Katalog'), findsOneWidget);

    // Tab Stok -> Sesuaikan (Modal Blur)
    await tester.tap(find.text('Stok'));
    await tester.pumpAndSettle();
    expect(find.text('Sebaran Stok per Lokasi'), findsOneWidget);

    await tester.tap(find.text('Sesuaikan').first);
    await tester.pumpAndSettle();
    expect(find.text('Sesuaikan Stok Lokasi'), findsOneWidget);
    expect(find.text('Setel'), findsNothing);
    expect(find.text('Barang rusak / cacat'), findsOneWidget);
    await tester.tap(find.text('Koreksi hitung fisik'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Simpan Perubahan'));
    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();
    expect(find.text('70 Unit'), findsOneWidget);

    // Tab Riwayat -> Klik Item -> Detail Riwayat Stok popup
    await tester.tap(find.text('Riwayat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Penerimaan Barang (GRN)'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Riwayat Stok'), findsOneWidget);
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();

    // Tab Barcode
    await tester.tap(find.text('Barcode'));
    await tester.pumpAndSettle();
    expect(find.text('Antrean Cetak Barcode'), findsOneWidget);
    expect(find.text('Cetak 25 Label'), findsOneWidget);

    // Delete Guard Produk (stok > 0 -> tidak dapat dihapus)
    await tester.tap(find.byIcon(Icons.more_vert_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus ke Tong Sampah'));
    await tester.pumpAndSettle();
    expect(find.text('Produk Tidak Dapat Dihapus'), findsOneWidget);
    await tester.tap(find.text('Mengerti'));
    await tester.pumpAndSettle();

    // 6. Kembali ke Persediaan -> Rak & Lokasi -> Kelola Rak + Modal Blur + Tong Sampah Rak
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView).first, const Offset(0, -400));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rak & Lokasi'));
    await tester.pumpAndSettle();
    expect(find.text('Kelola Rak'), findsOneWidget);
    expect(find.text('Rak A-01 (Periferal & Aksesoris)'), findsOneWidget);

    // Buka Modal Blur Tambah Rak Baru
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Rak Baru'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();

    // Tanpa Tong Sampah Rak (Recovery hanya di Stok Produk)
    expect(find.byTooltip('Tong Sampah Rak'), findsNothing);

    // 7. Kembali ke Persediaan -> Kelola Gudang (Read-Only Role Gudang)
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView).first, const Offset(0, -250));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kelola Gudang'));
    await tester.pumpAndSettle();
    expect(find.text('Kelola Gudang'), findsOneWidget);
    expect(find.text('Gudang Utama'), findsOneWidget);
    expect(find.byTooltip('Tong Sampah Gudang'), findsNothing);
    expect(find.text('Edit'), findsNothing);
    expect(find.byIcon(Icons.delete_outline_rounded), findsNothing);

    // 8. Kembali ke Persediaan -> Kategori Produk + Modal Tambah + Delete Guard (tanpa Tong Sampah)
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kategori'));
    await tester.pumpAndSettle();
    expect(find.text('Kategori Produk'), findsOneWidget);
    expect(find.text('Audio & Multimedia'), findsOneWidget);
    expect(find.byTooltip('Tong Sampah Kategori'), findsNothing);

    // Buka Modal Blur Tambah / Edit Kategori
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah / Edit Kategori'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();

    // Delete Guard Audio & Multimedia (itemCount > 0 -> Tidak Dapat Dihapus)
    await tester.tap(find.byIcon(Icons.delete_outline_rounded).first);
    await tester.pumpAndSettle();
    expect(find.text('Kategori Tidak Dapat Dihapus'), findsOneWidget);
    await tester.tap(find.text('Mengerti'));
    await tester.pumpAndSettle();

    // 9. Kembali ke Persediaan -> Daftar Pemasok -> Detail Sheet -> Ajukan Restock (PR)
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Daftar Pemasok'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Pemasok'), findsOneWidget);
    expect(find.text('PT Sinar Elektronik Nusantara'), findsOneWidget);

    await tester.tap(find.text('PT Sinar Elektronik Nusantara'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Pemasok'), findsOneWidget);
    expect(find.text('Ajukan Restock (PR)'), findsOneWidget);

    await tester.tap(find.text('Ajukan Restock (PR)'));
    await tester.pumpAndSettle();
    expect(find.text('Aktivitas Gudang'), findsOneWidget);
    expect(find.text('Permintaan Pembelian (PR)'), findsOneWidget);

    // Tutup/tunggu snackbar agar tidak menutupi bottom navbar
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // 10. Navbar -> Persediaan -> Laporan & Kartu Stok (tanpa Total Nilai Rp)
    await tester.tap(find.text('Persediaan'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Laporan & Kartu Stok'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Laporan & Kartu Stok'));
    await tester.pumpAndSettle();
    expect(find.text('Laporan & Kartu Stok'), findsOneWidget);
    expect(find.text('Umur Persediaan'), findsOneWidget);
    expect(find.text('Total Nilai'), findsNothing);
    expect(find.text('Stok Mengendap'), findsOneWidget);
    expect(find.text('Speaker Bluetooth Mini'), findsOneWidget);

    // Tab Pergerakan Barang
    await tester.tap(find.text('Pergerakan Barang'));
    await tester.pumpAndSettle();
    expect(find.text('Keyboard Mekanikal'), findsOneWidget);

    // Buka Detail Kartu Stok (Buku Mutasi Kronologis)
    await tester.tap(find.text('Keyboard Mekanikal'));
    await tester.pumpAndSettle();
    expect(find.text('Kartu Stok Produk'), findsOneWidget);
    expect(find.text('Histori Transaksi Kronologis'), findsOneWidget);
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();

    // 11. Navbar -> Aktivitas -> Siklus Penjualan (4-Step Tracking Flow)
    await tester.tap(find.text('Aktivitas'));
    await tester.pumpAndSettle();
    expect(find.text('Aktivitas Gudang'), findsOneWidget);

    // Step 2: Mulai Packing -> Proses Pengepakan -> Pecah Koli -> Hapus Pecahan -> Simpan & Finalisasi
    await tester.tap(find.text('Mulai Packing').first);
    await tester.pumpAndSettle();
    expect(find.text('Proses Pengepakan'), findsOneWidget);
    expect(find.text('Daftar Pesanan Faktur (Target)'), findsOneWidget);
    expect(find.text('SATUAN (TERKUNCI)'), findsOneWidget);
    expect(find.text('+ Tambah Item'), findsNothing);
    // Uji Pecah Koli & hapus pecahan (baris terakhir produk tetap terkunci)
    await tester.drag(find.byType(ListView).first, const Offset(0, -220));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pecah Koli').first);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Koli-2'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Koli-2'), findsOneWidget);
    expect(find.byTooltip('Hapus Koli Pecahan'), findsWidgets);
    await tester.tap(find.byTooltip('Hapus Koli Pecahan').last);
    await tester.pumpAndSettle();
    expect(find.text('Koli-2'), findsNothing);
    expect(find.byTooltip('Hapus Koli Pecahan'), findsNothing);
    await tester.tap(find.text('Simpan & Finalisasi'));
    await tester.pumpAndSettle();

    // Step 3: Detail Pengepakan -> Buat Surat Jalan (DO)
    expect(find.text('Detail Pengepakan'), findsOneWidget);
    await tester.tap(find.text('Buat Surat Jalan (DO)'));
    await tester.pumpAndSettle();

    // Step 3 Form: Buat Surat Jalan -> Kirim & Potong Stok
    expect(find.text('Buat Surat Jalan'), findsOneWidget);
    expect(find.text('TANGGAL PENGIRIMAN'), findsOneWidget);
    expect(find.text('EKSPEDISI *'), findsOneWidget);
    await tester.tap(find.text('Kirim & Potong Stok'));
    await tester.pumpAndSettle();

    // Step 4: Detail Surat Jalan & POD (Belum POD -> Konfirmasi POD -> Sudah POD -> Tutup)
    expect(find.text('Detail Surat Jalan & POD'), findsOneWidget);
    expect(find.text('Dalam Pengiriman'), findsWidgets);
    expect(find.text('Selesai (POD)'), findsNothing);
    expect(find.text('Tanda Tangan'), findsNothing);
    expect(find.text('Galeri'), findsNothing);
    await tester.ensureVisible(find.text('Ambil Foto Bukti (Kamera)'));
    expect(find.text('Ambil Foto Bukti (Kamera)'), findsOneWidget);

    // Validasi wajib foto kamera saat Konfirmasi POD tanpa foto
    await tester.tap(find.text('Konfirmasi POD'));
    await tester.pumpAndSettle();
    expect(find.text('Foto Bukti Wajib Diambil'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // Setelah foto kamera diambil -> Konfirmasi POD -> status terkunci Selesai (POD)
    Get.find<SiklusPenjualanController>().podPhotoPath.value =
        'pod_camera_test.jpg';
    await tester.pumpAndSettle();
    await tester.tap(find.text('Konfirmasi POD'));
    await tester.pumpAndSettle();
    expect(find.text('Tutup'), findsOneWidget);
    expect(find.text('Ambil Foto Bukti (Kamera)'), findsNothing);
    // Gulir kembali ke atas untuk memastikan header & banner POD terupdate benar
    await tester.drag(find.byType(ListView).first, const Offset(0, 600));
    await tester.pumpAndSettle();
    expect(find.text('Selesai (POD)'), findsOneWidget);
    expect(find.textContaining('Diterima Semua (POD)'), findsOneWidget);
    expect(find.textContaining('pada -.'), findsNothing);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();
    expect(find.text('Aktivitas Gudang'), findsOneWidget);

    // Flush Get.snackbar 3s timer cleanly
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // 12. Tab Siklus Pembelian (Tanpa tombol Terima Barang, Guard PR Menunggu Persetujuan, Koreksi opsional)
    await tester.tap(find.text('Siklus Pembelian'));
    await tester.pumpAndSettle();
    expect(find.text('Permintaan Pembelian (PR)'), findsOneWidget);
    expect(find.text('Penerimaan Barang (GRN)'), findsOneWidget);
    expect(find.text('Terima Barang'), findsNothing);
    expect(find.text('Riwayat Penerimaan Faktur'), findsNothing);
    expect(find.text('Penerimaan Gudang'), findsNothing);
    await tester.scrollUntilVisible(
      find.text('Semua (3)'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Semua (3)'), findsOneWidget);
    expect(find.text('Diterima'), findsWidgets);
    expect(find.text('Dikoreksi'), findsWidgets);

    // Kembali ke atas lalu uji Buat PR -> Kirim Permintaan -> redirect & popup Menunggu Persetujuan
    await tester.drag(find.byType(ListView).first, const Offset(0, 600));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buat PR'));
    await tester.pumpAndSettle();
    expect(find.text('Permintaan Pembelian Baru'), findsOneWidget);

    // Uji DatePicker Kalender di Buat PR (bukan ketik manual)
    await tester.tap(find.text('19 Okt 2026'));
    await tester.pumpAndSettle();
    expect(find.text('Pilih Tanggal PR'), findsOneWidget);
    await tester.tap(find.text('21'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pilih'));
    await tester.pumpAndSettle();
    expect(find.text('21 Okt 2026'), findsOneWidget);

    // Uji pencarian & penambahan produk elektronik berdasarkan Nama/SKU
    await tester.enterText(
      find.widgetWithText(TextField, 'Cari nama produk atau SKU...'),
      'Powerbank',
    );
    await tester.pumpAndSettle();
    expect(find.text('Powerbank 10000mAh'), findsOneWidget);
    await tester.drag(find.byType(ListView).first, const Offset(0, -240));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambahkan').first);
    await tester.pumpAndSettle();
    expect(find.text('ELK-PWB-07'), findsOneWidget);

    await tester.tap(find.text('Kirim Permintaan'));
    await tester.pumpAndSettle();
    expect(find.text('Aktivitas Gudang'), findsOneWidget);
    expect(find.textContaining('berhasil dikirim'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // PR baru (Menunggu Persetujuan) tidak boleh lanjut ke GRN
    await tester.tap(find.text('PR2610-0003'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Permintaan Pembelian'), findsOneWidget);
    await tester.tap(find.text('Proses Penerimaan Barang (GRN)'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Permintaan Pembelian'), findsOneWidget);
    expect(find.textContaining('menunggu persetujuan lebih lanjut'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // Kembali ke Aktivitas lalu buka PR Disetujui (PO) -> Buat GRN -> Detail GRN
    await tester.tap(find.byIcon(Icons.chevron_left_rounded).last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('PR2610-0001'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('PR2610-0001'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Permintaan Pembelian'), findsOneWidget);
    await tester.tap(find.text('Proses Penerimaan Barang (GRN)'));
    await tester.pumpAndSettle();
    expect(find.text('Penerimaan Barang Baru (GRN)'), findsOneWidget);

    // Uji DatePicker Kalender di Buat GRN (bukan ketik manual)
    await tester.tap(find.text('20 Okt 2026'));
    await tester.pumpAndSettle();
    expect(find.text('Pilih Tanggal Terima Barang'), findsOneWidget);
    await tester.tap(find.text('22'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pilih'));
    await tester.pumpAndSettle();
    expect(find.text('22 Okt 2026'), findsOneWidget);

    await tester.tap(find.text('Simpan & Tambah Stok'));
    await tester.pumpAndSettle();
    // Redirect langsung ke tab Siklus Pembelian + pop-up sukses + kartu PR hilang
    expect(find.text('Aktivitas Gudang'), findsOneWidget);
    expect(find.text('Penerimaan Barang Disimpan'), findsOneWidget);
    expect(find.text('PR2610-0001'), findsNothing);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // Buka detail GRN baru (RCV2610-0004): 1 tombol utama Selesai & tautan Koreksi Qty
    await tester.scrollUntilVisible(
      find.text('RCV2610-0004'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('RCV2610-0004'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Penerimaan Barang'), findsOneWidget);
    expect(find.text('Lihat Faktur Pembelian'), findsNothing);
    expect(find.text('Selesai'), findsOneWidget);
    expect(find.text('Koreksi Qty'), findsNothing);
    expect(find.textContaining('Ajukan Koreksi Qty'), findsOneWidget);

    // Uji modal blur Koreksi Penerimaan Barang lewat tautan pengecualian
    await tester.ensureVisible(find.textContaining('Ajukan Koreksi Qty'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Ajukan Koreksi Qty'));
    await tester.pumpAndSettle();
    expect(find.text('Koreksi Penerimaan Barang'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.remove).last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Salah hitung fisik');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Terapkan Koreksi'));
    await tester.pumpAndSettle();
    expect(find.text('Dikoreksi'), findsOneWidget);

    // Flush snackbar agar tombol Selesai tidak terhalang
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // Tekan tombol utama Selesai -> kembali ke Aktivitas -> Filter chip Dikoreksi
    await tester.tap(find.text('Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Aktivitas Gudang'), findsOneWidget);
    // Gulir ke atas dulu karena sebelumnya daftar sudah digulir ke RCV2610-0004
    await tester.drag(find.byType(ListView).first, const Offset(0, 600));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Semua (4)'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Dikoreksi').first);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('RCV2610-0004'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('RCV2610-0004'), findsOneWidget);
    expect(find.text('RCV2610-0002'), findsNothing);

    // 13. Navbar -> Persediaan -> Stok Opname (DatePicker Kalender, Sesi Hitung, Modal Blur Detail)
    await tester.tap(find.text('Persediaan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stok Opname'));
    await tester.pumpAndSettle();
    expect(find.text('Hitung Stok Langsung'), findsOneWidget);

    // Uji Pemilih Tanggal Kalender (tanpa ketik manual)
    await tester.tap(find.text('19 Okt 2026').first);
    await tester.pumpAndSettle();
    expect(find.text('Pilih Tanggal Opname'), findsOneWidget);
    await tester.tap(find.text('20'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pilih'));
    await tester.pumpAndSettle();
    expect(find.text('20 Okt 2026'), findsOneWidget);

    // Scroll ke Riwayat Opname Stok & buka Modal Blur Detail Opname
    await tester.drag(find.byType(ListView).first, const Offset(0, -450));
    await tester.pumpAndSettle();
    expect(find.text('Riwayat Opname Stok'), findsOneWidget);
    await tester.ensureVisible(find.text('Detail').first);
    await tester.tap(find.text('Detail').first);
    await tester.pumpAndSettle();
    expect(find.text('Detail Opname'), findsOneWidget);
    expect(find.text('Daftar Hasil Audit'), findsOneWidget);
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();

    // Kembali ke atas lalu Mulai Sesi Perhitungan Stok
    await tester.drag(find.byType(ListView).first, const Offset(0, 500));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Mulai Sesi Perhitungan'));
    await tester.tap(find.text('Mulai Sesi Perhitungan'));
    await tester.pumpAndSettle();
    expect(find.text('Sesi Perhitungan Stok'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pumpAndSettle();
    expect(find.text('Surplus +1'), findsOneWidget);
    await tester.tap(find.text('Selesaikan & Sesuaikan'));
    await tester.pumpAndSettle();
    expect(find.text('Hitung Stok Langsung'), findsOneWidget);

    // Flush Get.snackbar timer cleanly
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // 14. Navbar -> Beranda -> Scan Barcode Cepat (Ad-Hoc), Quick Menu Redirects & Tugas WMS
    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();
    expect(find.text('WMS StockMaster'), findsOneWidget);
    expect(find.text('SKU AKTIF'), findsOneWidget);
    expect(find.text('PACKING'), findsOneWidget);
    expect(find.text('PR AKTIF'), findsOneWidget);

    // Uji klik item Peringatan Stok Rendah -> langsung membuka Detail Produk
    await tester.ensureVisible(find.text('Adaptor Charger 65W'));
    await tester.tap(find.text('Adaptor Charger 65W'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Adaptor Charger 65W'), findsOneWidget);
    // Kembali ke Beranda -> scroll ke atas agar tombol cepat & banner scanner terlihat
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    expect(find.text('WMS StockMaster'), findsOneWidget);
    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, 600),
    );
    await tester.pumpAndSettle();

    // Uji Scan Barcode Cepat (Ad-Hoc): Torch ada, tanpa Galeri, popup tidak dikenali & redirect Detail Produk
    await tester.ensureVisible(find.text('Scan Barcode Cepat (Ad-Hoc)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Scan Barcode Cepat (Ad-Hoc)'));
    await tester.pumpAndSettle();
    expect(find.text('Scan Barcode Cepat'), findsOneWidget);
    expect(find.byTooltip('Nyalakan Senter'), findsOneWidget);
    expect(find.text('Galeri'), findsNothing);

    await tester.enterText(find.byType(TextField).last, '000000');
    await tester.tap(find.text('Cek'));
    await tester.pumpAndSettle();
    expect(find.text('Barcode Tidak Dikenali'), findsOneWidget);
    await tester.tap(find.text('Scan Lagi'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, '8991001000011');
    await tester.tap(find.text('Cek'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Speaker Bluetooth Mini'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    expect(find.text('WMS StockMaster'), findsOneWidget);
    expect(find.byType(RefreshIndicator), findsOneWidget);

    // Katalog & Stok -> Stok Produk
    await tester.ensureVisible(find.text('Katalog & Stok'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Katalog & Stok'));
    await tester.pumpAndSettle();
    expect(find.text('Stok Produk'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    // Mutasi & Opname -> Stok Opname
    await tester.tap(find.text('Mutasi & Opname'));
    await tester.pumpAndSettle();
    expect(find.text('Hitung Stok Langsung'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    // Terima Barang -> Aktivitas (Siklus Pembelian)
    await tester.tap(find.text('Terima Barang'));
    await tester.pumpAndSettle();
    expect(find.text('Aktivitas Gudang'), findsOneWidget);
    expect(find.text('Permintaan Pembelian (PR)'), findsOneWidget);

    // Kembali ke Beranda -> Semua Tugas -> Tugas WMS
    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Semua Tugas'));
    await tester.tap(find.text('Semua Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas WMS'), findsOneWidget);
    expect(find.text('TRF-261019-001'), findsOneWidget);

    // Proses Tugas -> Detail Tugas WMS (Barcode read-only, single-item bukan dropdown, Scan & Selesai)
    await tester.tap(find.text('Proses Tugas  >').first);
    await tester.pumpAndSettle();
    expect(find.text('Detail Tugas WMS'), findsOneWidget);
    expect(find.text('4% (1 / 24 Unit)'), findsOneWidget);
    expect(find.byType(DropdownButton<String>), findsNothing);
    final kbdBarcodeField =
        tester.widget<TextField>(find.widgetWithText(TextField, '8991001000028'));
    expect(kbdBarcodeField.readOnly, isTrue);

    await tester.ensureVisible(find.text('Konfirmasi Scanan'));
    await tester.tap(find.text('Konfirmasi Scanan'));
    await tester.pumpAndSettle();
    expect(find.text('Scan Barcode Tugas'), findsOneWidget);
    expect(find.byTooltip('Nyalakan Senter'), findsOneWidget);
    expect(find.text('Galeri'), findsNothing);
    await tester.enterText(find.byType(TextField).last, '8991001000028');
    await tester.tap(find.text('Cek'));
    await tester.pumpAndSettle();
    expect(find.text('8% (2 / 24 Unit)'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Selesai!'));
    await tester.tap(find.text('Selesai!'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('100% (24 / 24 Unit)'), findsOneWidget);
    await tester.ensureVisible(find.text('INFORMASI TUGAS'));
    expect(find.text('INFORMASI TUGAS'), findsOneWidget);
    expect(find.text('Tugas Selesai'), findsOneWidget);

    await tester.tap(find.text('Kembali ke Daftar Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas WMS'), findsOneWidget);

    // Uji barcode Speaker Bluetooth Mini di Tugas WMS (TRF-261019-002) sinkron dgn Detail Produk
    await tester.ensureVisible(find.text('Proses Tugas  >').first);
    await tester.tap(find.text('Proses Tugas  >').first);
    await tester.pumpAndSettle();
    final spkBarcodeField = tester
        .widget<TextField>(find.widgetWithText(TextField, '8991001000011'));
    expect(spkBarcodeField.readOnly, isTrue);
    await tester.ensureVisible(find.text('Konfirmasi Scanan'));
    await tester.tap(find.text('Konfirmasi Scanan'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, '8991001000011');
    await tester.tap(find.text('Cek'));
    await tester.pumpAndSettle();
    expect(find.text('5% (1 / 20 Unit)'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left_rounded).first);
    await tester.pumpAndSettle();
    expect(find.text('Tugas WMS'), findsOneWidget);

    // 15. Beranda -> Lonceng Notifikasi -> Hilangkan Titik Unread + Pop-up Action -> Tandai Dibaca
    await tester.tap(find.byTooltip('Kembali ke Beranda'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(WmsNotifBellButton),
        matching: find.text('3'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Notifikasi Gudang'));
    await tester.pumpAndSettle();
    expect(find.text('Notifikasi'), findsOneWidget);
    expect(find.text('Belum Dibaca (3)'), findsOneWidget);
    expect(find.text('Baru'), findsNWidgets(2));
    expect(find.text('Urgent'), findsOneWidget);

    // Buka notifikasi belum terbaca -> titik berkurang (3 -> 2) & popup CTA tampil
    await tester.tap(find.text('Faktur Baru: INV2610-0005'));
    await tester.pumpAndSettle();
    expect(find.text('Mulai Packing Sekarang'), findsOneWidget);
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();
    expect(find.text('Belum Dibaca (2)'), findsOneWidget);

    // Buka Alert stok menipis -> klik CTA langsung menuju Detail Produk terkait
    await tester.tap(find.text('Peringatan / Alert'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Peringatan: Stok Mouse Wireless Menipis!'));
    await tester.tap(find.text('Peringatan: Stok Mouse Wireless Menipis!'));
    await tester.pumpAndSettle();
    expect(find.text('Belum Dibaca (1)'), findsOneWidget);
    expect(find.text('Cek Stok & Ajukan Restok'), findsOneWidget);
    await tester.tap(find.text('Cek Stok & Ajukan Restok'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Mouse Wireless'), findsOneWidget);

    // Kembali ke Notifikasi -> Tandai Dibaca sisa 1 item -> badge di Beranda hilang
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Belum Dibaca (1)'), findsOneWidget);
    await tester.tap(find.text('Tandai Dibaca'));
    await tester.pumpAndSettle();
    expect(find.text('Belum Dibaca (0)'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    expect(find.text('WMS StockMaster'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(WmsNotifBellButton),
        matching: find.byType(Text),
      ),
      findsNothing,
    );

    // 16. Navbar -> Profil (tanpa PIN/Biometrik/Sesi/Scanner) -> Perbarui Profil -> Ubah Kata Sandi -> Sync
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Profil Saya'), findsOneWidget);
    expect(find.text('PIN Otorisasi Gudang'), findsNothing);
    expect(find.text('Keamanan Biometrik'), findsNothing);
    expect(find.text('Pengaturan Scanner'), findsNothing);
    expect(find.text('Sesi Perangkat Aktif'), findsNothing);
    expect(
      find.descendant(
        of: find.byType(WmsNotifBellButton),
        matching: find.byType(Text),
      ),
      findsNothing,
    );

    // Uji tombol ikon kamera pada avatar -> modal Foto Profil (Kamera & Galeri)
    await tester.tap(find.byIcon(Icons.camera_alt_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Foto Profil'), findsOneWidget);
    expect(find.text('Ambil Foto dari Kamera'), findsOneWidget);
    expect(find.text('Pilih dari Galeri'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    // Accordion Perbarui Profil
    await tester.tap(find.text('Perbarui Profil'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Rhiki Sulistiyo');
    await tester.ensureVisible(find.text('Simpan'));
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Rhiki Sulistiyo'), findsWidgets);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Accordion Ubah Kata Sandi (Sangat Lemah -> Cukup -> Kuat + Checklist 4 Syarat)
    await tester.ensureVisible(find.text('Ubah Kata Sandi'));
    await tester.tap(find.text('Ubah Kata Sandi'));
    await tester.pumpAndSettle();
    expect(find.text('Sangat Lemah'), findsOneWidget);
    expect(find.text('Minimal 8 karakter'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'lama123');
    await tester.enterText(find.byType(TextField).at(1), 'Gudang12!');
    await tester.pumpAndSettle();
    expect(find.text('Cukup'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(1), 'GudangKu123!');
    await tester.enterText(find.byType(TextField).at(2), 'GudangKu123!');
    await tester.pumpAndSettle();
    expect(find.text('Kuat'), findsOneWidget);
    expect(find.text('Konfirmasi kata sandi cocok'), findsOneWidget);

    await tester.ensureVisible(find.text('Perbarui Kata Sandi'));
    await tester.tap(find.text('Perbarui Kata Sandi'));
    await tester.pumpAndSettle();
    expect(find.text('Kata Sandi Diperbarui'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Sinkronisasi Offline -> Switch Offline <-> Sync
    await tester.drag(find.byType(ListView).first, const Offset(0, -450));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sinkronisasi Offline'));
    await tester.tap(find.text('Sinkronisasi Offline'));
    await tester.pumpAndSettle();
    expect(find.text('Sinkronisasi Data Offline'), findsOneWidget);
    expect(find.text('Semua Data Telah Tersinkron'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('2 Transaksi Lokal'), findsOneWidget);
    await tester.tap(find.text('Sinkronkan'));
    await tester.pumpAndSettle();
    expect(find.text('0 Transaksi Lokal'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Kembali ke Profil -> Keluar dari Akun -> Lupa Kata Sandi (Strength Bar)
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).first, const Offset(0, -350));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Keluar dari Akun'));
    await tester.tap(find.text('Keluar dari Akun'));
    await tester.pumpAndSettle();
    expect(find.text('Masuk Akun Gudang'), findsOneWidget);

    await tester.tap(find.text('Lupa Kata Sandi?'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'rhiki@stockmaster.com');
    await tester.tap(find.text('Kirim Kode'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.text('Masukkan Kode Verifikasi'), findsOneWidget);
    expect(find.text('Sangat Lemah'), findsOneWidget);
  });
}
