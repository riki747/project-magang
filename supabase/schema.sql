-- ============================================================================
-- STOCKMASTER WMS (TOKO & GUDANG ELEKTRONIK) - SUPABASE POSTGRESQL SCHEMA
-- ============================================================================
-- Arsitektur: Offline-First (Flutter Isar + Supabase PostgreSQL)
-- Keputusan Final Audit:
--   1. Seluruh PK sinkron menggunakan UUID (`gen_random_uuid()`), bukan INT AUTO_INCREMENT.
--   2. Kolom `deleted_at` terpasang pada ke-4 tabel master:
--      `warehouses`, `racks`, `categories`, `products` (soft-delete untuk integritas histori).
--      Di UI Role Gudang: Tong Sampah (Recovery) hanya untuk `products`;
--      `racks` & `categories` memakai Delete Guard (soft-delete di belakang layar);
--      `warehouses` bersifat Read-Only.
--   3. `products.harga_beli` & `products.harga_jual` tetap disimpan di DB untuk
--      kebutuhan ERP multi-role, namun disembunyikan dari UI Role Gudang.
--   4. `purchase_requests.lampiran_file` opsional (nullable TEXT, tanpa wajib upload Storage).
--   5. Kolom usang sudah DIHAPUS: `pin_otorisasi`, `pin_verified_by`, `tanda_tangan`,
--      `jabatan`, `racks.zona`.
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Helper trigger pembaruan `updated_at` otomatis (dibutuhkan delta pull Isar)
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

-- ============================================================================
-- MODUL 1: MASTER DATA & INVENTORI
-- ============================================================================

-- 1. Gudang (Read-Only di Role Gudang; Admin mengelola via dashboard)
CREATE TABLE IF NOT EXISTS public.warehouses (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  kode_gudang       TEXT UNIQUE NOT NULL,
  nama_gudang       TEXT NOT NULL,
  lokasi_cabang     TEXT NOT NULL DEFAULT 'Kantor Pusat',
  alamat            TEXT,
  max_sku_capacity  INTEGER NOT NULL DEFAULT 100 CHECK (max_sku_capacity >= 0),
  is_active         BOOLEAN NOT NULL DEFAULT true,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  deleted_at        TIMESTAMPTZ NULL
);

CREATE TRIGGER trg_warehouses_updated_at
  BEFORE UPDATE ON public.warehouses
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 2. Rak / Lokasi Penyimpanan
CREATE TABLE IF NOT EXISTS public.racks (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  kode_rak          TEXT UNIQUE NOT NULL,
  nama_rak          TEXT NOT NULL,
  location_type     TEXT NOT NULL DEFAULT 'Gudang'
                    CHECK (location_type IN ('Gudang', 'Cabang')),
  max_sku           INTEGER NOT NULL DEFAULT 50 CHECK (max_sku >= 0),
  deskripsi         TEXT NOT NULL DEFAULT '',
  is_active         BOOLEAN NOT NULL DEFAULT true,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  deleted_at        TIMESTAMPTZ NULL
);

CREATE TRIGGER trg_racks_updated_at
  BEFORE UPDATE ON public.racks
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 3. Kategori Produk & Jasa (Elektronik)
CREATE TABLE IF NOT EXISTS public.categories (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  kode_kategori     TEXT UNIQUE NOT NULL,
  nama_kategori     TEXT NOT NULL,
  tipe              TEXT NOT NULL DEFAULT 'Barang'
                    CHECK (tipe IN ('Barang', 'Jasa')),
  location_scope    TEXT NOT NULL DEFAULT 'Semua Lokasi',
  deskripsi         TEXT NOT NULL DEFAULT '',
  is_active         BOOLEAN NOT NULL DEFAULT true,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  deleted_at        TIMESTAMPTZ NULL
);

CREATE TRIGGER trg_categories_updated_at
  BEFORE UPDATE ON public.categories
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 4. Master Pemasok (Read-Only untuk Role Gudang; kontak privat hanya di sisi Admin/Manager)
CREATE TABLE IF NOT EXISTS public.suppliers (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  kode_pemasok      TEXT UNIQUE NOT NULL,
  nama_pemasok      TEXT NOT NULL,
  kategori_utama    TEXT NOT NULL,
  alamat_wilayah    TEXT NOT NULL DEFAULT '',
  lead_time         TEXT NOT NULL DEFAULT '1-3 Hari',
  is_active         BOOLEAN NOT NULL DEFAULT true,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_suppliers_updated_at
  BEFORE UPDATE ON public.suppliers
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 5. Profil Petugas Gudang (terhubung ke Supabase Auth `auth.users`)
CREATE TABLE IF NOT EXISTS public.warehouse_officers (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  auth_user_id      UUID UNIQUE NULL REFERENCES auth.users(id) ON DELETE SET NULL,
  employee_code     TEXT UNIQUE NOT NULL,
  nama_lengkap      TEXT NOT NULL,
  email             TEXT UNIQUE NOT NULL,
  role              TEXT NOT NULL DEFAULT 'gudang'
                    CHECK (role IN ('gudang', 'manager', 'finance', 'superadmin')),
  warehouse_id      UUID NULL REFERENCES public.warehouses(id) ON DELETE SET NULL,
  avatar_url        TEXT NULL,
  status            TEXT NOT NULL DEFAULT 'Aktif'
                    CHECK (status IN ('Aktif', 'Nonaktif')),
  joined_at         TIMESTAMPTZ NOT NULL DEFAULT now(),
  last_login_at     TIMESTAMPTZ NULL,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_officers_updated_at
  BEFORE UPDATE ON public.warehouse_officers
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 6. Master Produk Elektronik
-- Catatan RBAC: `harga_beli` & `harga_jual` TETAP tersimpan untuk arsitektur
-- multi-role ERP, namun tidak ditampilkan pada UI Role Gudang.
CREATE TABLE IF NOT EXISTS public.products (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  sku               TEXT UNIQUE NOT NULL,
  barcode           TEXT NULL,
  nama_produk       TEXT NOT NULL,
  category_id       UUID NOT NULL REFERENCES public.categories(id) ON DELETE RESTRICT,
  supplier_id       UUID NULL REFERENCES public.suppliers(id) ON DELETE SET NULL,
  default_rack_id   UUID NULL REFERENCES public.racks(id) ON DELETE SET NULL,
  merek             TEXT NOT NULL DEFAULT 'Standar',
  satuan            TEXT NOT NULL DEFAULT 'Pcs'
                    CHECK (satuan IN ('Unit', 'Pcs', 'Set', 'Pack', 'Box', 'Dus', 'Roll', 'Meter')),
  tax_type          TEXT NOT NULL DEFAULT 'Pajak Eksklusif'
                    CHECK (tax_type IN ('Pajak Eksklusif', 'Pajak Inklusif', 'Bebas Pajak')),
  tax_percent       INTEGER NOT NULL DEFAULT 11 CHECK (tax_percent BETWEEN 0 AND 100),
  type_label        TEXT NOT NULL DEFAULT 'Standar',
  min_stok          INTEGER NOT NULL DEFAULT 10 CHECK (min_stok >= 0),
  harga_beli        NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (harga_beli >= 0),
  harga_jual        NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (harga_jual >= 0),
  pos_min_qty       INTEGER NOT NULL DEFAULT 1 CHECK (pos_min_qty >= 0),
  pos_max_qty       INTEGER NOT NULL DEFAULT 50 CHECK (pos_max_qty >= 0),
  b2b_min_qty       INTEGER NOT NULL DEFAULT 5 CHECK (b2b_min_qty >= 0),
  b2b_max_qty       INTEGER NOT NULL DEFAULT 500 CHECK (b2b_max_qty >= 0),
  deskripsi         TEXT NOT NULL DEFAULT '',
  photo_url         TEXT NULL,
  is_active         BOOLEAN NOT NULL DEFAULT true,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  deleted_at        TIMESTAMPTZ NULL
);

CREATE UNIQUE INDEX IF NOT EXISTS uq_products_barcode_active
  ON public.products (barcode)
  WHERE barcode IS NOT NULL AND barcode <> '' AND deleted_at IS NULL;

CREATE TRIGGER trg_products_updated_at
  BEFORE UPDATE ON public.products
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 7. Saldo Stok Fisik per Produk x Gudang x Rak
CREATE TABLE IF NOT EXISTS public.inventory (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  rack_id           UUID NOT NULL REFERENCES public.racks(id) ON DELETE RESTRICT,
  qty_stok          INTEGER NOT NULL DEFAULT 0 CHECK (qty_stok >= 0),
  max_capacity      INTEGER NOT NULL DEFAULT 1000 CHECK (max_capacity >= 0),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT uq_inventory_prod_wh_rack UNIQUE (product_id, warehouse_id, rack_id)
);

CREATE TRIGGER trg_inventory_updated_at
  BEFORE UPDATE ON public.inventory
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- ============================================================================
-- MODUL 2: SIKLUS PENJUALAN (STOK KELUAR)
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.invoices (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  no_invoice        TEXT UNIQUE NOT NULL,
  customer_name     TEXT NOT NULL,
  customer_address  TEXT NOT NULL DEFAULT '',
  tanggal_invoice   DATE NOT NULL,
  is_walk_in        BOOLEAN NOT NULL DEFAULT false,
  catatan           TEXT NOT NULL DEFAULT '',
  status            TEXT NOT NULL DEFAULT 'menunggu_packing'
                    CHECK (status IN ('menunggu_packing', 'sudah_dipacking', 'dikirim', 'selesai')),
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_invoices_updated_at
  BEFORE UPDATE ON public.invoices
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TABLE IF NOT EXISTS public.invoice_items (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  invoice_id        UUID NOT NULL REFERENCES public.invoices(id) ON DELETE CASCADE,
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  qty_dipesan       INTEGER NOT NULL CHECK (qty_dipesan > 0),
  satuan            TEXT NOT NULL
                    CHECK (satuan IN ('Unit', 'Pcs', 'Set', 'Pack', 'Box', 'Dus', 'Roll', 'Meter')),
  catatan           TEXT NOT NULL DEFAULT '',
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_invoice_items_invoice
  ON public.invoice_items (invoice_id);

CREATE TRIGGER trg_invoice_items_updated_at
  BEFORE UPDATE ON public.invoice_items
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TABLE IF NOT EXISTS public.packings (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  no_packing        TEXT UNIQUE NOT NULL,
  invoice_id        UUID NOT NULL REFERENCES public.invoices(id) ON DELETE RESTRICT,
  officer_id        UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  tanggal_packing   DATE NOT NULL,
  total_koli        INTEGER NOT NULL DEFAULT 1 CHECK (total_koli >= 1),
  catatan           TEXT NOT NULL DEFAULT '',
  status            TEXT NOT NULL DEFAULT 'sudah_dipacking'
                    CHECK (status IN ('draf', 'sudah_dipacking', 'dibatalkan')),
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_packings_updated_at
  BEFORE UPDATE ON public.packings
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- Cegah double-packing: maksimal 1 dokumen packing aktif per faktur
CREATE UNIQUE INDEX IF NOT EXISTS uq_packings_invoice_active
  ON public.packings (invoice_id)
  WHERE status <> 'dibatalkan';

CREATE TABLE IF NOT EXISTS public.packing_items (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  packing_id        UUID NOT NULL REFERENCES public.packings(id) ON DELETE CASCADE,
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  koli_label        TEXT NOT NULL DEFAULT 'Koli-1',
  qty_packed        INTEGER NOT NULL CHECK (qty_packed > 0),
  satuan            TEXT NOT NULL
                    CHECK (satuan IN ('Unit', 'Pcs', 'Set', 'Pack', 'Box', 'Dus', 'Roll', 'Meter')),
  dimensi_p_l_t     TEXT NOT NULL DEFAULT '',
  catatan           TEXT NOT NULL DEFAULT ''
);

CREATE TABLE IF NOT EXISTS public.delivery_orders (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  no_sj             TEXT UNIQUE NOT NULL,
  packing_id        UUID NOT NULL REFERENCES public.packings(id) ON DELETE RESTRICT,
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  officer_id        UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  tanggal_kirim     DATE NOT NULL,
  jenis_pengiriman  TEXT NOT NULL DEFAULT 'Ekspedisi / Kurir',
  ekspedisi         TEXT NOT NULL DEFAULT '',
  no_resi           TEXT NOT NULL DEFAULT '',
  nama_supir        TEXT NOT NULL DEFAULT '',
  no_polisi         TEXT NOT NULL DEFAULT '',
  penerima_nama     TEXT NOT NULL,
  alamat_kirim      TEXT NOT NULL DEFAULT '',
  catatan           TEXT NOT NULL DEFAULT '',
  status            TEXT NOT NULL DEFAULT 'dalam_pengiriman'
                    CHECK (status IN ('dalam_pengiriman', 'dikonfirmasi_pod')),
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_delivery_orders_updated_at
  BEFORE UPDATE ON public.delivery_orders
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- Mencegah duplikat Surat Jalan untuk packing_id yang sama (potong stok dobel)
CREATE UNIQUE INDEX IF NOT EXISTS uq_delivery_orders_packing
  ON public.delivery_orders (packing_id);

-- Proof of Delivery (tanpa kolom tanda_tangan & jabatan; wajib foto kamera + nama penerima)
CREATE TABLE IF NOT EXISTS public.proof_of_deliveries (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  delivery_order_id UUID UNIQUE NOT NULL REFERENCES public.delivery_orders(id) ON DELETE CASCADE,
  nama_penerima     TEXT NOT NULL,
  kondisi_barang    TEXT NOT NULL DEFAULT 'baik'
                    CHECK (kondisi_barang IN ('baik', 'kurang', 'rusak')),
  foto_bukti_url    TEXT NULL,
  tanggal_pod       TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_pod_updated_at
  BEFORE UPDATE ON public.proof_of_deliveries
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- ============================================================================
-- MODUL 3: SIKLUS PEMBELIAN (STOK MASUK)
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.purchase_requests (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  no_pr             TEXT UNIQUE NOT NULL,
  no_po_referensi   TEXT NULL,
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  supplier_id       UUID NULL REFERENCES public.suppliers(id) ON DELETE SET NULL,
  officer_id        UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  tanggal_pr        DATE NOT NULL,
  tanggal_pengiriman DATE NOT NULL,
  catatan           TEXT NOT NULL DEFAULT '',
  lampiran_file     TEXT NULL, -- Opsional (nullable text, tanpa wajib upload Storage)
  status            TEXT NOT NULL DEFAULT 'menunggu_persetujuan'
                    CHECK (status IN ('draf', 'menunggu_persetujuan', 'disetujui_po')),
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_pr_updated_at
  BEFORE UPDATE ON public.purchase_requests
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TABLE IF NOT EXISTS public.pr_items (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  pr_id             UUID NOT NULL REFERENCES public.purchase_requests(id) ON DELETE CASCADE,
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  qty_diminta       INTEGER NOT NULL CHECK (qty_diminta > 0),
  remaining_qty     INTEGER NOT NULL DEFAULT 0 CHECK (remaining_qty >= 0),
  satuan            TEXT NOT NULL
                    CHECK (satuan IN ('Unit', 'Pcs', 'Set', 'Pack', 'Box', 'Dus', 'Roll', 'Meter')),
  catatan           TEXT NOT NULL DEFAULT ''
);

CREATE TABLE IF NOT EXISTS public.goods_receipt_notes (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  no_grn            TEXT UNIQUE NOT NULL,
  pr_id             UUID NULL REFERENCES public.purchase_requests(id) ON DELETE SET NULL,
  no_po             TEXT NOT NULL,
  no_surat_jalan    TEXT NOT NULL,
  supplier_id       UUID NOT NULL REFERENCES public.suppliers(id) ON DELETE RESTRICT,
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  officer_id        UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  kurir             TEXT NOT NULL DEFAULT 'Kurir Internal',
  tanggal_terima    DATE NOT NULL,
  received_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
  kondisi           TEXT NOT NULL DEFAULT 'baik'
                    CHECK (kondisi IN ('baik', 'kurang', 'rusak_sebagian')),
  catatan           TEXT NOT NULL DEFAULT '',
  status            TEXT NOT NULL DEFAULT 'diterima'
                    CHECK (status IN ('diterima', 'dikoreksi')),
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_grn_updated_at
  BEFORE UPDATE ON public.goods_receipt_notes
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TABLE IF NOT EXISTS public.grn_items (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  grn_id            UUID NOT NULL REFERENCES public.goods_receipt_notes(id) ON DELETE CASCADE,
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  qty_po            INTEGER NOT NULL CHECK (qty_po >= 0),
  qty_awal          INTEGER NOT NULL CHECK (qty_awal >= 0),
  qty_diterima      INTEGER NOT NULL CHECK (qty_diterima >= 0),
  satuan            TEXT NOT NULL
                    CHECK (satuan IN ('Unit', 'Pcs', 'Set', 'Pack', 'Box', 'Dus', 'Roll', 'Meter')),
  kondisi           TEXT NOT NULL DEFAULT 'baik'
                    CHECK (kondisi IN ('baik', 'kurang', 'rusak_sebagian'))
);

-- Koreksi GRN tanpa kolom `pin_verified_by` (PIN 6 digit dihapus)
CREATE TABLE IF NOT EXISTS public.grn_corrections (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  grn_id            UUID NOT NULL REFERENCES public.goods_receipt_notes(id) ON DELETE RESTRICT,
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  qty_sebelum       INTEGER NOT NULL CHECK (qty_sebelum >= 0),
  qty_sesudah       INTEGER NOT NULL CHECK (qty_sesudah >= 0),
  alasan_koreksi    TEXT NOT NULL,
  officer_id        UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  corrected_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ============================================================================
-- MODUL 4: STOK OPNAME, BATCH UMUR STOK & KARTU STOK (AUDIT TRAIL)
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.stock_batches (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  rack_id           UUID NOT NULL REFERENCES public.racks(id) ON DELETE RESTRICT,
  grn_id            UUID NULL REFERENCES public.goods_receipt_notes(id) ON DELETE SET NULL,
  received_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
  qty_remaining     INTEGER NOT NULL DEFAULT 0 CHECK (qty_remaining >= 0),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_stock_batches_updated_at
  BEFORE UPDATE ON public.stock_batches
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TABLE IF NOT EXISTS public.stock_opnames (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  no_opname         TEXT UNIQUE NOT NULL,
  tanggal_opname    DATE NOT NULL,
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  filter_kategori   TEXT NOT NULL DEFAULT 'Semua Kategori',
  filter_merek      TEXT NOT NULL DEFAULT 'Semua Merek',
  officer_id        UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  total_item_diperiksa INTEGER NOT NULL DEFAULT 0,
  total_item_susut  INTEGER NOT NULL DEFAULT 0,
  total_item_surplus INTEGER NOT NULL DEFAULT 0,
  catatan           TEXT NOT NULL DEFAULT '',
  status            TEXT NOT NULL DEFAULT 'menghitung'
                    CHECK (status IN ('menghitung', 'selesai')),
  completed_at      TIMESTAMPTZ NULL,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_opnames_updated_at
  BEFORE UPDATE ON public.stock_opnames
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TABLE IF NOT EXISTS public.opname_items (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  opname_id         UUID NOT NULL REFERENCES public.stock_opnames(id) ON DELETE CASCADE,
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  qty_sistem        INTEGER NOT NULL CHECK (qty_sistem >= 0),
  qty_fisik         INTEGER NOT NULL CHECK (qty_fisik >= 0),
  selisih           INTEGER NOT NULL,
  status_item       TEXT NOT NULL CHECK (status_item IN ('sesuai', 'surplus', 'susut'))
);

-- Kartu Stok (Immutable Append-Only Ledger)
CREATE TABLE IF NOT EXISTS public.inventory_logs (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  rack_id           UUID NULL REFERENCES public.racks(id) ON DELETE SET NULL,
  officer_id        UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  mutation_category TEXT NOT NULL
                    CHECK (mutation_category IN ('Masuk', 'Keluar', 'Penyesuaian')),
  tipe_mutasi       TEXT NOT NULL
                    CHECK (tipe_mutasi IN (
                      'masuk_grn', 'koreksi_grn', 'keluar_sj',
                      'opname_surplus', 'opname_susut', 'penyesuaian_manual',
                      'transfer_masuk', 'transfer_keluar', 'retur_pelanggan'
                    )),
  ref_doc_no        TEXT NOT NULL,
  qty_sebelum       INTEGER NOT NULL CHECK (qty_sebelum >= 0),
  qty_perubahan     INTEGER NOT NULL,
  qty_saldo_akhir   INTEGER NOT NULL CHECK (qty_saldo_akhir >= 0),
  catatan           TEXT NOT NULL DEFAULT '',
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_inventory_logs_product_time
  ON public.inventory_logs (product_id, created_at DESC);

-- ============================================================================
-- MODUL 5: TUGAS WMS & NOTIFIKASI REALTIME
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.wms_tasks (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  no_tugas          TEXT UNIQUE NOT NULL,
  tipe_tugas        TEXT NOT NULL CHECK (tipe_tugas IN ('penyimpanan', 'transfer')),
  doc_type_label    TEXT NOT NULL DEFAULT 'Transfer Stok',
  warehouse_id      UUID NOT NULL REFERENCES public.warehouses(id) ON DELETE RESTRICT,
  created_by_id     UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  assigned_to_id    UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE SET NULL,
  prioritas         TEXT NOT NULL DEFAULT 'Normal'
                    CHECK (prioritas IN ('Rendah', 'Normal', 'Tinggi')),
  target_date       DATE NOT NULL DEFAULT CURRENT_DATE,
  kemajuan_persen   INTEGER NOT NULL DEFAULT 0 CHECK (kemajuan_persen BETWEEN 0 AND 100),
  status            TEXT NOT NULL DEFAULT 'menunggu'
                    CHECK (status IN ('menunggu', 'sedang_diproses', 'selesai', 'dibatalkan')),
  started_at        TIMESTAMPTZ NULL,
  finished_at       TIMESTAMPTZ NULL,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_wms_tasks_updated_at
  BEFORE UPDATE ON public.wms_tasks
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TABLE IF NOT EXISTS public.wms_task_items (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  task_id           UUID NOT NULL REFERENCES public.wms_tasks(id) ON DELETE CASCADE,
  product_id        UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  rack_asal_id      UUID NULL REFERENCES public.racks(id) ON DELETE SET NULL,
  rack_tujuan_id    UUID NOT NULL REFERENCES public.racks(id) ON DELETE RESTRICT,
  qty_diminta       INTEGER NOT NULL CHECK (qty_diminta > 0),
  qty_diproses      INTEGER NOT NULL DEFAULT 0 CHECK (qty_diproses >= 0),
  satuan            TEXT NOT NULL
                    CHECK (satuan IN ('Unit', 'Pcs', 'Set', 'Pack', 'Box', 'Dus', 'Roll', 'Meter'))
);

CREATE TABLE IF NOT EXISTS public.notifications (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  warehouse_id      UUID NULL REFERENCES public.warehouses(id) ON DELETE SET NULL,
  recipient_user_id UUID NULL REFERENCES public.warehouse_officers(id) ON DELETE CASCADE,
  title             TEXT NOT NULL,
  message           TEXT NOT NULL,
  source_module     TEXT NOT NULL,
  category          TEXT NOT NULL
                    CHECK (category IN ('Peringatan / Alert', 'Logistik', 'Tugas WMS')),
  ref_code          TEXT NOT NULL DEFAULT '',
  action_label      TEXT NOT NULL DEFAULT 'Lihat Detail',
  action_hint       TEXT NOT NULL DEFAULT '',
  notif_type        TEXT NOT NULL
                    CHECK (notif_type IN (
                      'packing', 'purchase_grn', 'low_stock_alert',
                      'transfer_task', 'delivery_pod', 'opname_result'
                    )),
  is_alert          BOOLEAN NOT NULL DEFAULT false,
  is_read           BOOLEAN NOT NULL DEFAULT false,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TRIGGER trg_notifications_updated_at
  BEFORE UPDATE ON public.notifications
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- ============================================================================
-- VIEW OPERASIONAL ROLE GUDANG (TANPA KOLOM HARGA / RUPIAH)
-- ============================================================================
-- `security_invoker = true` memastikan RLS tetap mengikuti user yang memanggil.
CREATE OR REPLACE VIEW public.v_products_gudang
WITH (security_invoker = true) AS
SELECT
  p.id, p.sku, p.barcode, p.nama_produk, p.category_id, p.supplier_id,
  p.default_rack_id, p.merek, p.satuan, p.tax_type, p.tax_percent,
  p.type_label, p.min_stok, p.pos_min_qty, p.pos_max_qty,
  p.b2b_min_qty, p.b2b_max_qty, p.deskripsi, p.photo_url,
  p.is_active, p.created_at, p.updated_at, p.deleted_at
FROM public.products p;

-- ============================================================================
-- ROW LEVEL SECURITY (RLS) DASAR
-- ============================================================================
-- Aktifkan RLS; kebijakan detail produksi dapat diperketat berdasarkan `auth.uid()`
ALTER TABLE public.warehouses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.racks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.suppliers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.warehouse_officers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.products ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.inventory ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.stock_batches ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.inventory_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.invoices ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.invoice_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.packings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.packing_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.delivery_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.proof_of_deliveries ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.purchase_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pr_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.goods_receipt_notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.grn_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.grn_corrections ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.stock_opnames ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.opname_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.wms_tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.wms_task_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

-- Kebijakan contoh untuk pengguna terautentikasi (Role Gudang read-only pada warehouses & suppliers)
CREATE POLICY "warehouses_read_auth" ON public.warehouses
  FOR SELECT TO authenticated USING (true);
CREATE POLICY "suppliers_read_auth" ON public.suppliers
  FOR SELECT TO authenticated USING (true);
CREATE POLICY "logs_insert_auth" ON public.inventory_logs
  FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "logs_read_auth" ON public.inventory_logs
  FOR SELECT TO authenticated USING (true);

-- Kebijakan CRUD dasar untuk tabel operasional (dapat disesuaikan per warehouse_id saat produksi)
DO $$
DECLARE
  tbl TEXT;
BEGIN
  FOREACH tbl IN ARRAY ARRAY[
    'racks', 'categories', 'warehouse_officers', 'products', 'inventory',
    'stock_batches', 'invoices', 'invoice_items', 'packings', 'packing_items', 'delivery_orders',
    'proof_of_deliveries', 'purchase_requests', 'pr_items',
    'goods_receipt_notes', 'grn_items', 'grn_corrections',
    'stock_opnames', 'opname_items', 'wms_tasks', 'wms_task_items', 'notifications'
  ]
  LOOP
    EXECUTE format(
      'CREATE POLICY %I ON public.%I FOR ALL TO authenticated USING (true) WITH CHECK (true)',
      tbl || '_auth_all', tbl
    );
  END LOOP;
END $$;

-- ============================================================================
-- STORED PROCEDURE (RPC) ATOMIK UNTUK MUTASI STOK + KARTU STOK
-- ============================================================================
-- Memastikan update saldo `inventory` & insert `inventory_logs` selalu atomik
-- dan idempoten saat retry sinkronisasi offline melalui parameter `p_log_id`.
-- Catatan transfer lintas gudang: `warehouse_id` selalu diselesaikan dari
-- `public.racks.warehouse_id` milik `p_rack_id` (bukan selalu `wms_tasks.warehouse_id`).
CREATE OR REPLACE FUNCTION public.apply_stock_mutation(
  p_product_id UUID,
  p_warehouse_id UUID,
  p_rack_id UUID,
  p_officer_id UUID,
  p_mutation_category TEXT,
  p_tipe_mutasi TEXT,
  p_ref_doc_no TEXT,
  p_delta INTEGER,
  p_catatan TEXT DEFAULT '',
  p_log_id UUID DEFAULT NULL
)
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_before      INTEGER := 0;
  v_after       INTEGER := 0;
  v_rack_wh_id  UUID;
  v_existing_ok BOOLEAN := false;
BEGIN
  -- Idempotency guard: bila retry sync mengirim `p_log_id` yang sudah tercatat,
  -- kembalikan saldo akhir tanpa menggandakan mutasi stok.
  IF p_log_id IS NOT NULL THEN
    SELECT qty_saldo_akhir, true
      INTO v_after, v_existing_ok
    FROM public.inventory_logs
    WHERE id = p_log_id;

    IF v_existing_ok THEN
      RETURN v_after;
    END IF;
  END IF;

  -- Resolusi gudang pemilik rak sebenarnya (aman untuk transfer lintas gudang)
  SELECT warehouse_id INTO v_rack_wh_id
  FROM public.racks
  WHERE id = p_rack_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Rak % tidak ditemukan', p_rack_id;
  END IF;

  IF p_warehouse_id IS NOT NULL AND p_warehouse_id <> v_rack_wh_id THEN
    RAISE NOTICE 'warehouse_id (%) berbeda dengan pemilik rak (%); menggunakan gudang rak.',
      p_warehouse_id, v_rack_wh_id;
  END IF;

  SELECT qty_stok INTO v_before
  FROM public.inventory
  WHERE product_id = p_product_id
    AND warehouse_id = v_rack_wh_id
    AND rack_id = p_rack_id
  FOR UPDATE;

  IF NOT FOUND THEN
    v_before := 0;
    v_after := p_delta;
    IF v_after < 0 THEN
      RAISE EXCEPTION 'Stok tidak mencukupi untuk produk % di rak %', p_product_id, p_rack_id;
    END IF;
    INSERT INTO public.inventory (product_id, warehouse_id, rack_id, qty_stok)
    VALUES (p_product_id, v_rack_wh_id, p_rack_id, v_after);
  ELSE
    v_after := v_before + p_delta;
    IF v_after < 0 THEN
      RAISE EXCEPTION 'Stok tidak mencukupi (saldo %, perubahan %)', v_before, p_delta;
    END IF;
    UPDATE public.inventory
    SET qty_stok = v_after
    WHERE product_id = p_product_id
      AND warehouse_id = v_rack_wh_id
      AND rack_id = p_rack_id;
  END IF;

  INSERT INTO public.inventory_logs (
    id, product_id, warehouse_id, rack_id, officer_id,
    mutation_category, tipe_mutasi, ref_doc_no,
    qty_sebelum, qty_perubahan, qty_saldo_akhir, catatan
  ) VALUES (
    COALESCE(p_log_id, gen_random_uuid()),
    p_product_id, v_rack_wh_id, p_rack_id, p_officer_id,
    p_mutation_category, p_tipe_mutasi, p_ref_doc_no,
    v_before, p_delta, v_after, COALESCE(p_catatan, '')
  );

  RETURN v_after;
END;
$$;

-- ============================================================================
-- SUPABASE STORAGE: BUCKET FOTO PRODUK (`product-images`)
-- ============================================================================
-- Dipakai lewat helper terpusat `SupabaseService.uploadLocalImage` & `SyncEngine`
-- untuk meng-upload `ProductLocal.localPhotoPath` ke `products.photo_url`.
INSERT INTO storage.buckets (id, name, public)
VALUES ('product-images', 'product-images', true)
ON CONFLICT (id) DO UPDATE SET public = true;

DROP POLICY IF EXISTS "product_images_public_read" ON storage.objects;
CREATE POLICY "product_images_public_read"
  ON storage.objects FOR SELECT
  TO public
  USING (bucket_id = 'product-images');

DROP POLICY IF EXISTS "product_images_auth_insert" ON storage.objects;
CREATE POLICY "product_images_auth_insert"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (bucket_id = 'product-images');

DROP POLICY IF EXISTS "product_images_auth_update" ON storage.objects;
CREATE POLICY "product_images_auth_update"
  ON storage.objects FOR UPDATE
  TO authenticated
  USING (bucket_id = 'product-images')
  WITH CHECK (bucket_id = 'product-images');

DROP POLICY IF EXISTS "product_images_auth_delete" ON storage.objects;
CREATE POLICY "product_images_auth_delete"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (bucket_id = 'product-images');

-- ============================================================================
-- SUPABASE STORAGE: BUCKET FOTO PROFIL PETUGAS (`avatars`)
-- ============================================================================
-- Dipakai lewat helper terpusat `SupabaseService.uploadLocalImage` & `SyncEngine`
-- untuk meng-upload `OfficerProfileLocal.localPhotoPath` (`{officerId}.{ext}`)
-- dan mengisi kolom `warehouse_officers.avatar_url`.
INSERT INTO storage.buckets (id, name, public)
VALUES ('avatars', 'avatars', true)
ON CONFLICT (id) DO UPDATE SET public = true;

DROP POLICY IF EXISTS "avatars_public_read" ON storage.objects;
CREATE POLICY "avatars_public_read"
  ON storage.objects FOR SELECT
  TO public
  USING (bucket_id = 'avatars');

DROP POLICY IF EXISTS "avatars_auth_insert" ON storage.objects;
CREATE POLICY "avatars_auth_insert"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (bucket_id = 'avatars');

DROP POLICY IF EXISTS "avatars_auth_update" ON storage.objects;
CREATE POLICY "avatars_auth_update"
  ON storage.objects FOR UPDATE
  TO authenticated
  USING (bucket_id = 'avatars')
  WITH CHECK (bucket_id = 'avatars');

DROP POLICY IF EXISTS "avatars_auth_delete" ON storage.objects;
CREATE POLICY "avatars_auth_delete"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (bucket_id = 'avatars');

-- ============================================================================
-- SUPABASE STORAGE: BUCKET BUKTI PENGIRIMAN POD (`pod-evidences`)
-- ============================================================================
-- Dipakai lewat helper terpusat `SupabaseService.uploadLocalImage` & `SyncEngine`
-- untuk meng-upload `PodLocal.localPhotoPath` (`{deliveryOrderId}.{ext}`)
-- dan mengisi kolom `proof_of_deliveries.foto_bukti_url`.
INSERT INTO storage.buckets (id, name, public)
VALUES ('pod-evidences', 'pod-evidences', true)
ON CONFLICT (id) DO UPDATE SET public = true;

DROP POLICY IF EXISTS "pod_evidences_public_read" ON storage.objects;
CREATE POLICY "pod_evidences_public_read"
  ON storage.objects FOR SELECT
  TO public
  USING (bucket_id = 'pod-evidences');

DROP POLICY IF EXISTS "pod_evidences_auth_insert" ON storage.objects;
CREATE POLICY "pod_evidences_auth_insert"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (bucket_id = 'pod-evidences');

DROP POLICY IF EXISTS "pod_evidences_auth_update" ON storage.objects;
CREATE POLICY "pod_evidences_auth_update"
  ON storage.objects FOR UPDATE
  TO authenticated
  USING (bucket_id = 'pod-evidences')
  WITH CHECK (bucket_id = 'pod-evidences');

DROP POLICY IF EXISTS "pod_evidences_auth_delete" ON storage.objects;
CREATE POLICY "pod_evidences_auth_delete"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (bucket_id = 'pod-evidences');
