-- ============================================================================
-- STOCKMASTER WMS - SEED DATA DEMO (100% TOKO & GUDANG ELEKTRONIK)
-- ============================================================================
-- 100% IDEMPOTEN: seluruh tabel memakai UUID tetap + `ON CONFLICT (...) DO NOTHING`
-- sehingga aman dijalankan berulang kali di Supabase SQL Editor tanpa duplikat.
-- Seluruh SKU, barcode unik, kategori, rak, pemasok, dan satuan diselaraskan
-- penuh dengan data mock di aplikasi Flutter.
-- ============================================================================

-- 1. Gudang
INSERT INTO public.warehouses (id, kode_gudang, nama_gudang, lokasi_cabang, alamat, max_sku_capacity, is_active) VALUES
  ('11111111-1111-4111-8111-000000000001', 'GDG-001', 'Gudang Utama', 'Kantor Pusat', 'Jl. Raya Industri No. 45', 167, true),
  ('11111111-1111-4111-8111-000000000002', 'GDG-002', 'Cabang Selatan', 'Cabang Selatan', 'Jl. Ahmad Yani No. 12', 129, true),
  ('11111111-1111-4111-8111-000000000003', 'GDG-003', 'Gudang Cadangan Timur', 'Kantor Pusat', 'Jl. Lingkar Timur No. 3', 100, false)
ON CONFLICT (id) DO NOTHING;

-- 2. Rak Penyimpanan (Zona Elektronik)
INSERT INTO public.racks (id, warehouse_id, kode_rak, nama_rak, location_type, max_sku, deskripsi, is_active) VALUES
  ('22222222-2222-4222-8222-000000000001', '11111111-1111-4111-8111-000000000001', 'RAK-A01', 'Rak A-01 (Periferal & Aksesoris)', 'Gudang', 50, 'Penyimpanan keyboard, mouse, dan periferal komputer', true),
  ('22222222-2222-4222-8222-000000000002', '11111111-1111-4111-8111-000000000001', 'RAK-A02', 'Rak A-02 (Audio & Gadget)', 'Gudang', 40, 'Zona speaker bluetooth, powerbank, dan charger', true),
  ('22222222-2222-4222-8222-000000000003', '11111111-1111-4111-8111-000000000001', 'RAK-B01', 'Rak B-01 (Kelistrikan & Lampu)', 'Gudang', 40, 'Area lampu LED, baterai, dan stop kontak', true),
  ('22222222-2222-4222-8222-000000000004', '11111111-1111-4111-8111-000000000001', 'RAK-C01', 'Rak C-01 (Kabel & Roll)', 'Gudang', 35, 'Penyimpanan kabel HDMI dan roll kabel LAN Cat6', true),
  ('22222222-2222-4222-8222-000000000005', '11111111-1111-4111-8111-000000000002', 'RAK-D01', 'Rak D-01 (Display Cabang)', 'Cabang', 30, 'Rak etalase display cabang selatan', true),
  ('22222222-2222-4222-8222-000000000006', '11111111-1111-4111-8111-000000000002', 'RAK-D02', 'Rak D-02 (Aksesoris Cabang)', 'Cabang', 25, 'Rak stok cadangan aksesoris cabang selatan', true)
ON CONFLICT (id) DO NOTHING;

-- 3. Kategori (Barang & Jasa Elektronik)
INSERT INTO public.categories (id, kode_kategori, nama_kategori, tipe, location_scope, deskripsi, is_active) VALUES
  ('33333333-3333-4333-8333-000000000001', 'KAT-ELK-01', 'Audio & Multimedia', 'Barang', 'Semua Lokasi', 'Speaker bluetooth, headset, dan perangkat audio portabel', true),
  ('33333333-3333-4333-8333-000000000002', 'KAT-ELK-02', 'Periferal & Komputer', 'Barang', 'Gudang Utama', 'Keyboard mekanikal, mouse wireless, dan aksesoris PC', true),
  ('33333333-3333-4333-8333-000000000003', 'KAT-ELK-03', 'Kabel & Konektor', 'Barang', 'Semua Lokasi', 'Kabel HDMI, kabel LAN Cat6, dan konektor jaringan', true),
  ('33333333-3333-4333-8333-000000000004', 'KAT-ELK-04', 'Kelistrikan & Lampu', 'Barang', 'Semua Lokasi', 'Lampu LED, baterai alkaline, dan stop kontak pengaman', true),
  ('33333333-3333-4333-8333-000000000005', 'KAT-ELK-05', 'Aksesoris Gadget', 'Barang', 'Cabang Selatan', 'Adaptor charger cepat, powerbank, dan pelindung perangkat', true),
  ('33333333-3333-4333-8333-000000000006', 'KAT-JSA-01', 'Jasa Perakitan & Packing', 'Jasa', 'Gudang Utama', 'Layanan perakitan unit, uji fungsi, dan packing ekstra', true)
ON CONFLICT (id) DO NOTHING;

-- 4. Pemasok Elektronik Netral
INSERT INTO public.suppliers (id, kode_pemasok, nama_pemasok, kategori_utama, alamat_wilayah, lead_time, is_active) VALUES
  ('44444444-4444-4444-8444-000000000001', 'SUP-001', 'PT Sinar Elektronik Nusantara', 'Audio & Multimedia', 'Kawasan Industri Blok C-12, Kec. Utara', '1-2 Hari', true),
  ('44444444-4444-4444-8444-000000000002', 'SUP-002', 'CV Tech Mandiri', 'Periferal & Komputer', 'Jl. Teknologi Timur No. 28, Kec. Barat', '2-3 Hari', true),
  ('44444444-4444-4444-8444-000000000003', 'SUP-003', 'UD Prima Komponen', 'Kabel & Konektor', 'Komplek Pergudangan Niaga Kav. 5', '1-3 Hari', true),
  ('44444444-4444-4444-8444-000000000004', 'SUP-004', 'PT Daya Listrik Utama', 'Kelistrikan & Lampu', 'Jl. Merdeka Selatan No. 88', '2-4 Hari', true)
ON CONFLICT (id) DO NOTHING;

-- 5. Petugas Gudang (Data Netral)
INSERT INTO public.warehouse_officers (id, employee_code, nama_lengkap, email, role, warehouse_id, status) VALUES
  ('55555555-5555-4555-8555-000000000001', '#GDG-2026-01', 'Rhiki Sulistiyo', 'rhiki@stockmaster.com', 'gudang', '11111111-1111-4111-8111-000000000001', 'Aktif'),
  ('55555555-5555-4555-8555-000000000002', '#GDG-2026-02', 'Azmi Pratama', 'azmi@stockmaster.com', 'gudang', '11111111-1111-4111-8111-000000000001', 'Aktif'),
  ('55555555-5555-4555-8555-000000000003', '#GDG-2026-03', 'Naufal Hakim', 'naufal@stockmaster.com', 'gudang', '11111111-1111-4111-8111-000000000002', 'Aktif')
ON CONFLICT (id) DO NOTHING;

-- 6. Produk Elektronik (10 aktif + 2 arsip Tong Sampah `deleted_at`)
INSERT INTO public.products (
  id, sku, barcode, nama_produk, category_id, supplier_id, default_rack_id,
  merek, satuan, min_stok, harga_beli, harga_jual, deskripsi, is_active, deleted_at
) VALUES
  ('66666666-6666-4666-8666-000000000001', 'ELK-SPK-01', '8991001000011', 'Speaker Bluetooth Mini', '33333333-3333-4333-8333-000000000001', '44444444-4444-4444-8444-000000000001', '22222222-2222-4222-8222-000000000002', 'SoundMax', 'Unit', 10, 95000, 145000, 'Speaker bluetooth portabel 10W dengan baterai tahan 8 jam.', true, NULL),
  ('66666666-6666-4666-8666-000000000002', 'ELK-KBD-02', '8991001000028', 'Keyboard Mekanikal', '33333333-3333-4333-8333-000000000002', '44444444-4444-4444-8444-000000000002', '22222222-2222-4222-8222-000000000001', 'KeyPro', 'Unit', 10, 220000, 349000, 'Keyboard mekanikal 87 tombol switch tactile RGB.', true, NULL),
  ('66666666-6666-4666-8666-000000000003', 'ELK-MSE-03', '8991001000035', 'Mouse Wireless', '33333333-3333-4333-8333-000000000002', '44444444-4444-4444-8444-000000000002', '22222222-2222-4222-8222-000000000001', 'KeyPro', 'Pcs', 15, 58000, 95000, 'Mouse wireless ergonomis 2.4GHz dengan receiver nano USB.', true, NULL),
  ('66666666-6666-4666-8666-000000000004', 'ELK-CHG-04', '8991001000042', 'Adaptor Charger 65W', '33333333-3333-4333-8333-000000000005', '44444444-4444-4444-8444-000000000001', '22222222-2222-4222-8222-000000000002', 'VoltFast', 'Pcs', 10, 115000, 189000, 'Adaptor charger GaN 65W USB-C Power Delivery.', true, NULL),
  ('66666666-6666-4666-8666-000000000005', 'ELK-HDM-05', '8991001000059', 'Kabel HDMI 2m', '33333333-3333-4333-8333-000000000003', '44444444-4444-4444-8444-000000000003', '22222222-2222-4222-8222-000000000004', 'LinkCore', 'Pcs', 15, 28000, 55000, 'Kabel HDMI 2.0 braided panjang 2 meter dukung 4K 60Hz.', true, NULL),
  ('66666666-6666-4666-8666-000000000006', 'ELK-LMP-06', '8991001000066', 'Lampu LED 12W', '33333333-3333-4333-8333-000000000004', '44444444-4444-4444-8444-000000000004', '22222222-2222-4222-8222-000000000003', 'LumenTech', 'Box', 20, 145000, 210000, 'Lampu LED hemat energi 12W putih dingin isi 1 box.', true, NULL),
  ('66666666-6666-4666-8666-000000000007', 'ELK-PWB-07', '8991001000073', 'Powerbank 10000mAh', '33333333-3333-4333-8333-000000000005', '44444444-4444-4444-8444-000000000001', '22222222-2222-4222-8222-000000000002', 'VoltFast', 'Unit', 12, 125000, 199000, 'Powerbank tipis 10000mAh dual output fast charging.', true, NULL),
  ('66666666-6666-4666-8666-000000000008', 'ELK-LAN-08', '8991001000080', 'Kabel LAN Cat6', '33333333-3333-4333-8333-000000000003', '44444444-4444-4444-8444-000000000003', '22222222-2222-4222-8222-000000000004', 'LinkCore', 'Roll', 5, 420000, 580000, 'Kabel jaringan LAN UTP Cat6 100 meter per roll.', true, NULL),
  ('66666666-6666-4666-8666-000000000009', 'ELK-BAT-09', '8991001000097', 'Baterai Alkaline AA', '33333333-3333-4333-8333-000000000004', '44444444-4444-4444-8444-000000000004', '22222222-2222-4222-8222-000000000003', 'DayaMax', 'Pack', 25, 19000, 32000, 'Baterai alkaline ukuran AA tahan lama isi 4 pcs per pack.', true, NULL),
  ('66666666-6666-4666-8666-000000000010', 'ELK-STK-10', '8991001000103', 'Stop Kontak 4 Lubang', '33333333-3333-4333-8333-000000000004', '44444444-4444-4444-8444-000000000004', '22222222-2222-4222-8222-000000000003', 'DayaMax', 'Set', 10, 42000, 69000, 'Stop kontak 4 lubang dengan saklar indikator dan kabel 3m.', true, NULL),
  -- Produk di Tong Sampah (Soft Deleted)
  ('66666666-6666-4666-8666-000000000091', 'ELK-AUX-91', '8991001000912', 'Kabel Audio AUX 1m', '33333333-3333-4333-8333-000000000003', '44444444-4444-4444-8444-000000000003', '22222222-2222-4222-8222-000000000004', 'LinkCore', 'Pcs', 10, 12000, 25000, 'Kabel audio 3.5mm male-to-male (arsip nonaktif).', false, now()),
  ('66666666-6666-4666-8666-000000000092', 'ELK-HDS-92', '8991001000929', 'Headset Kabel Studio', '33333333-3333-4333-8333-000000000001', '44444444-4444-4444-8444-000000000001', '22222222-2222-4222-8222-000000000002', 'SoundMax', 'Unit', 5, 85000, 139000, 'Headset monitor kabel over-ear (arsip nonaktif).', false, now())
ON CONFLICT (id) DO NOTHING;

-- 7. Saldo Stok Fisik (`inventory`)
-- Catatan konsistensi: Keyboard Mekanikal (ELK-KBD-02) di RAK-A01 diset 30 Unit
-- agar mencukupi tugas TRF-261019-001 (qty_diminta = 24 Unit) ke RAK-D01.
INSERT INTO public.inventory (product_id, warehouse_id, rack_id, qty_stok, max_capacity) VALUES
  ('66666666-6666-4666-8666-000000000001', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000002', 45, 500),
  ('66666666-6666-4666-8666-000000000001', '11111111-1111-4111-8111-000000000002', '22222222-2222-4222-8222-000000000005', 15, 200),
  ('66666666-6666-4666-8666-000000000002', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000001', 30, 300),
  ('66666666-6666-4666-8666-000000000002', '11111111-1111-4111-8111-000000000002', '22222222-2222-4222-8222-000000000005', 6, 100),
  ('66666666-6666-4666-8666-000000000003', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000001', 4, 400),
  ('66666666-6666-4666-8666-000000000004', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000002', 0, 300),
  ('66666666-6666-4666-8666-000000000005', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000004', 32, 600),
  ('66666666-6666-4666-8666-000000000006', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000003', 60, 800),
  ('66666666-6666-4666-8666-000000000006', '11111111-1111-4111-8111-000000000002', '22222222-2222-4222-8222-000000000006', 20, 200),
  ('66666666-6666-4666-8666-000000000007', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000002', 8, 250),
  ('66666666-6666-4666-8666-000000000008', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000004', 0, 150),
  ('66666666-6666-4666-8666-000000000009', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000003', 140, 1000),
  ('66666666-6666-4666-8666-000000000010', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000003', 28, 300)
ON CONFLICT (product_id, warehouse_id, rack_id) DO NOTHING;

-- 8. Faktur Penjualan & Detail Item Faktur (`invoice_items`)
INSERT INTO public.invoices (id, no_invoice, customer_name, customer_address, tanggal_invoice, is_walk_in, catatan, status) VALUES
  ('77777777-7777-4777-8777-000000000001', 'POS2610-0010', 'Pelanggan Toko', 'Walk-In Counter', '2026-10-13', true, 'Faktur walk-in harus dipacking terpisah.', 'menunggu_packing'),
  ('77777777-7777-4777-8777-000000000002', 'INV2610-0005', 'Toko Elektronik Sentosa', 'Jl. Raya Garut No. 45', '2026-10-18', false, 'Pesanan grosir cabang.', 'menunggu_packing')
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.invoice_items (id, invoice_id, product_id, qty_dipesan, satuan, catatan) VALUES
  ('77777777-7777-4777-8777-100000000001', '77777777-7777-4777-8777-000000000001', '66666666-6666-4666-8666-000000000005', 2, 'Pcs', 'Ambil langsung di kasir'),
  ('77777777-7777-4777-8777-100000000002', '77777777-7777-4777-8777-000000000002', '66666666-6666-4666-8666-000000000001', 4, 'Unit', 'Sesuai notifikasi packing INV2610-0005')
ON CONFLICT (id) DO NOTHING;

-- 9. Permintaan Pembelian (PR) & Detail Item PR
-- Catatan: PR2610-0001 sudah terhubung ke RCV2610-0002 (disembunyikan di daftar PR aktif),
-- sedangkan PR2610-0003 & PR2610-0004 berstatus `disetujui_po` tanpa GRN untuk demo GRN.
INSERT INTO public.purchase_requests (id, no_pr, no_po_referensi, warehouse_id, supplier_id, officer_id, tanggal_pr, tanggal_pengiriman, catatan, lampiran_file, status) VALUES
  ('88888888-8888-4888-8888-000000000001', 'PR2610-0001', 'PUR2610-0001', '11111111-1111-4111-8111-000000000001', '44444444-4444-4444-8444-000000000001', '55555555-5555-4555-8555-000000000001', '2026-10-19', '2026-10-20', 'Restok cepat Adaptor Charger 65W yang habis.', NULL, 'disetujui_po'),
  ('88888888-8888-4888-8888-000000000002', 'PR2610-0002', NULL, '11111111-1111-4111-8111-000000000001', '44444444-4444-4444-8444-000000000003', '55555555-5555-4555-8555-000000000002', '2026-10-18', '2026-10-22', 'Pengajuan restok Kabel LAN Cat6.', NULL, 'menunggu_persetujuan'),
  ('88888888-8888-4888-8888-000000000003', 'PR2610-0003', 'PUR2610-0003', '11111111-1111-4111-8111-000000000001', '44444444-4444-4444-8444-000000000001', '55555555-5555-4555-8555-000000000001', '2026-10-21', '2026-10-23', 'Demo GRN: restok Powerbank 10000mAh yang menipis.', NULL, 'disetujui_po'),
  ('88888888-8888-4888-8888-000000000004', 'PR2610-0004', 'PUR2610-0004', '11111111-1111-4111-8111-000000000001', '44444444-4444-4444-8444-000000000002', '55555555-5555-4555-8555-000000000002', '2026-10-21', '2026-10-24', 'Demo GRN: restok Mouse Wireless untuk Gudang Utama.', NULL, 'disetujui_po')
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.pr_items (id, pr_id, product_id, qty_diminta, remaining_qty, satuan, catatan) VALUES
  ('88888888-8888-4888-8888-100000000001', '88888888-8888-4888-8888-000000000001', '66666666-6666-4666-8666-000000000004', 50, 50, 'Pcs', 'Stok habis'),
  ('88888888-8888-4888-8888-100000000002', '88888888-8888-4888-8888-000000000002', '66666666-6666-4666-8666-000000000008', 10, 10, 'Roll', 'Kebutuhan instalasi'),
  ('88888888-8888-4888-8888-100000000003', '88888888-8888-4888-8888-000000000003', '66666666-6666-4666-8666-000000000007', 20, 20, 'Unit', 'Restok stok menipis'),
  ('88888888-8888-4888-8888-100000000004', '88888888-8888-4888-8888-000000000004', '66666666-6666-4666-8666-000000000003', 30, 30, 'Pcs', 'Restok stok menipis')
ON CONFLICT (id) DO NOTHING;

-- 10. Penerimaan Barang (GRN) & Detail Item GRN
INSERT INTO public.goods_receipt_notes (id, no_grn, pr_id, no_po, no_surat_jalan, supplier_id, warehouse_id, officer_id, kurir, tanggal_terima, received_at, kondisi, catatan, status) VALUES
  ('aaaaaaaa-aaaa-4aaa-8aaa-000000000001', 'RCV2610-0002', '88888888-8888-4888-8888-000000000001', 'PUR2610-0001', 'SJ-PO-8821', '44444444-4444-4444-8444-000000000001', '11111111-1111-4111-8111-000000000001', '55555555-5555-4555-8555-000000000001', 'Kurir Internal', '2026-10-20', '2026-10-20T03:30:00Z', 'baik', 'Barang tiba lengkap dan telah diperiksa fisik.', 'diterima')
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.grn_items (id, grn_id, product_id, qty_po, qty_awal, qty_diterima, satuan, kondisi) VALUES
  ('aaaaaaaa-aaaa-4aaa-8aaa-100000000001', 'aaaaaaaa-aaaa-4aaa-8aaa-000000000001', '66666666-6666-4666-8666-000000000001', 20, 20, 20, 'Unit', 'baik')
ON CONFLICT (id) DO NOTHING;

-- 11. Stock Batches (Umur Persediaan: sertakan 2 batch > 90 hari agar kartu Stok Mengendap terisi)
INSERT INTO public.stock_batches (id, product_id, warehouse_id, rack_id, grn_id, received_at, qty_remaining) VALUES
  ('bbbbbbbb-bbbb-4bbb-8bbb-000000000001', '66666666-6666-4666-8666-000000000001', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000002', 'aaaaaaaa-aaaa-4aaa-8aaa-000000000001', now() - interval '12 days', 45),
  ('bbbbbbbb-bbbb-4bbb-8bbb-000000000002', '66666666-6666-4666-8666-000000000006', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000003', NULL, now() - interval '45 days', 52),
  ('bbbbbbbb-bbbb-4bbb-8bbb-000000000003', '66666666-6666-4666-8666-000000000006', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000003', NULL, now() - interval '115 days', 8),
  ('bbbbbbbb-bbbb-4bbb-8bbb-000000000004', '66666666-6666-4666-8666-000000000005', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000004', NULL, now() - interval '102 days', 10)
ON CONFLICT (id) DO NOTHING;

-- 12. Stok Opname (`selesai` & `menghitung`) + Detail Item Opname
INSERT INTO public.stock_opnames (id, no_opname, tanggal_opname, warehouse_id, filter_kategori, filter_merek, officer_id, total_item_diperiksa, total_item_susut, total_item_surplus, catatan, status, completed_at) VALUES
  ('cccccccc-cccc-4ccc-8ccc-000000000001', 'OPN-6AD57FE438B97', '2026-10-19', '11111111-1111-4111-8111-000000000001', 'Kelistrikan & Lampu', 'Semua Merek', '55555555-5555-4555-8555-000000000001', 1, 0, 1, 'Audit bulanan area Kelistrikan & Lampu, ditemukan 1 surplus box LED.', 'selesai', '2026-10-19T04:45:00Z'),
  ('cccccccc-cccc-4ccc-8ccc-000000000002', 'OPN-6AD57D2DA3703', '2026-10-19', '11111111-1111-4111-8111-000000000001', 'Semua Kategori', 'Semua Merek', '55555555-5555-4555-8555-000000000001', 2, 0, 1, 'Audit stok berkala rak periferal & audio.', 'menghitung', NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.opname_items (id, opname_id, product_id, qty_sistem, qty_fisik, selisih, status_item) VALUES
  ('cccccccc-cccc-4ccc-8ccc-100000000001', 'cccccccc-cccc-4ccc-8ccc-000000000001', '66666666-6666-4666-8666-000000000006', 59, 60, 1, 'surplus'),
  ('cccccccc-cccc-4ccc-8ccc-100000000002', 'cccccccc-cccc-4ccc-8ccc-000000000002', '66666666-6666-4666-8666-000000000001', 45, 46, 1, 'surplus'),
  ('cccccccc-cccc-4ccc-8ccc-100000000003', 'cccccccc-cccc-4ccc-8ccc-000000000002', '66666666-6666-4666-8666-000000000002', 30, 30, 0, 'sesuai')
ON CONFLICT (id) DO NOTHING;

-- 13. Log Kartu Stok (`inventory_logs`, Immutable Audit Trail)
INSERT INTO public.inventory_logs (id, product_id, warehouse_id, rack_id, officer_id, mutation_category, tipe_mutasi, ref_doc_no, qty_sebelum, qty_perubahan, qty_saldo_akhir, catatan, created_at) VALUES
  ('dddddddd-dddd-4ddd-8ddd-000000000001', '66666666-6666-4666-8666-000000000001', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000002', '55555555-5555-4555-8555-000000000001', 'Masuk', 'masuk_grn', 'RCV2610-0002', 25, 20, 45, 'Restok dari PT Sinar Elektronik Nusantara', '2026-10-20T03:30:00Z'),
  ('dddddddd-dddd-4ddd-8ddd-000000000002', '66666666-6666-4666-8666-000000000006', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000003', '55555555-5555-4555-8555-000000000001', 'Penyesuaian', 'opname_surplus', 'OPN-6AD57FE438B97', 59, 1, 60, 'Surplus 1 box saat audit opname', '2026-10-19T04:45:00Z'),
  ('dddddddd-dddd-4ddd-8ddd-000000000003', '66666666-6666-4666-8666-000000000002', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000001', '55555555-5555-4555-8555-000000000002', 'Keluar', 'keluar_sj', 'SJ2610-0004', 36, -6, 30, 'Pengeluaran pesanan cabang', '2026-10-17T08:12:00Z'),
  ('dddddddd-dddd-4ddd-8ddd-000000000004', '66666666-6666-4666-8666-000000000003', '11111111-1111-4111-8111-000000000001', '22222222-2222-4222-8222-000000000001', '55555555-5555-4555-8555-000000000002', 'Penyesuaian', 'opname_susut', 'OPN-6AD55A19C0411', 6, -2, 4, '2 pcs kemasan rusak saat cek fisik', '2026-10-12T09:20:00Z')
ON CONFLICT (id) DO NOTHING;

-- 14. Tugas WMS Demo
-- CATATAN TRANSFER LINTAS GUDANG:
-- TRF-261019-001 & TRF-261019-002 memindahkan stok dari Gudang Utama (`RAK-A01`/`RAK-A02`)
-- ke Cabang Selatan (`RAK-D01`). Saat eksekusi di Supabase via `apply_stock_mutation(...)`,
-- fungsi otomatis menyelesaikan `warehouse_id` dari `racks.warehouse_id` rak asal/tujuan
-- (bukan selalu dari `wms_tasks.warehouse_id`).
INSERT INTO public.wms_tasks (id, no_tugas, tipe_tugas, doc_type_label, warehouse_id, created_by_id, assigned_to_id, prioritas, target_date, kemajuan_persen, status) VALUES
  ('99999999-9999-4999-8999-000000000001', 'TRF-261019-001', 'transfer', 'Transfer Stok', '11111111-1111-4111-8111-000000000001', '55555555-5555-4555-8555-000000000002', '55555555-5555-4555-8555-000000000001', 'Normal', '2026-10-19', 4, 'sedang_diproses'),
  ('99999999-9999-4999-8999-000000000002', 'TRF-261019-002', 'transfer', 'Mutasi Stok', '11111111-1111-4111-8111-000000000001', '55555555-5555-4555-8555-000000000002', '55555555-5555-4555-8555-000000000001', 'Normal', '2026-10-19', 0, 'menunggu'),
  ('99999999-9999-4999-8999-000000000003', 'PUT-261018-001', 'penyimpanan', 'Penyimpanan Rak', '11111111-1111-4111-8111-000000000001', '55555555-5555-4555-8555-000000000002', '55555555-5555-4555-8555-000000000003', 'Normal', '2026-10-18', 100, 'selesai')
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.wms_task_items (id, task_id, product_id, rack_asal_id, rack_tujuan_id, qty_diminta, qty_diproses, satuan) VALUES
  ('99999999-9999-4999-8999-100000000001', '99999999-9999-4999-8999-000000000001', '66666666-6666-4666-8666-000000000002', '22222222-2222-4222-8222-000000000001', '22222222-2222-4222-8222-000000000005', 24, 1, 'Unit'),
  ('99999999-9999-4999-8999-100000000002', '99999999-9999-4999-8999-000000000002', '66666666-6666-4666-8666-000000000001', '22222222-2222-4222-8222-000000000002', '22222222-2222-4222-8222-000000000005', 20, 0, 'Unit'),
  ('99999999-9999-4999-8999-100000000003', '99999999-9999-4999-8999-000000000003', '66666666-6666-4666-8666-000000000005', NULL, '22222222-2222-4222-8222-000000000004', 40, 40, 'Pcs')
ON CONFLICT (id) DO NOTHING;

-- 15. Notifikasi Realtime Demo
INSERT INTO public.notifications (id, warehouse_id, recipient_user_id, title, message, source_module, category, ref_code, action_label, action_hint, notif_type, is_alert, is_read) VALUES
  ('eeeeeeee-eeee-4eee-8eee-000000000001', '11111111-1111-4111-8111-000000000001', '55555555-5555-4555-8555-000000000001', 'Faktur Baru: INV2610-0005', 'Pesanan baru siap dipacking: 4 Unit Speaker Bluetooth Mini. Segera lakukan pengepakan di antrean.', 'Siklus Penjualan', 'Logistik', 'INV2610-0005', 'Mulai Packing Sekarang', 'Buka antrean Siklus Penjualan dan siapkan Koli pengepakan.', 'packing', false, false),
  ('eeeeeeee-eeee-4eee-8eee-000000000002', '11111111-1111-4111-8111-000000000001', '55555555-5555-4555-8555-000000000001', 'PR #PR2610-0001 Disetujui menjadi PO', 'Permintaan Pembelian disetujui (PO: PUR2610-0001) untuk Adaptor Charger 65W. Siap diproses GRN.', 'Siklus Pembelian', 'Logistik', 'PUR2610-0001', 'Proses Penerimaan (GRN)', 'Catat fisik kedatangan barang pada Siklus Pembelian.', 'purchase_grn', false, false),
  ('eeeeeeee-eeee-4eee-8eee-000000000003', '11111111-1111-4111-8111-000000000001', '55555555-5555-4555-8555-000000000001', 'Peringatan: Stok Mouse Wireless Menipis!', 'Sisa stok di Gudang Utama tinggal 4 Pcs (Batas minimum: 15 Pcs). Segera ajukan PR baru.', 'Stok & Inventori', 'Peringatan / Alert', 'ELK-MSE-03', 'Cek Stok & Ajukan Restok', 'Periksa stok terkini di Katalog Produk atau buat PR baru.', 'low_stock_alert', true, false)
ON CONFLICT (id) DO NOTHING;
