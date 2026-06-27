-- =========================================================
-- SCRIPT ANTI-BLUNDER FINAL EVENTIX (Sync PRD 100% - REVISI 2)
-- Mengakomodasi skema asli Rafi tanpa menabrak kolom lama
-- =========================================================

USE db_pengelolaan_seminar;

-- =========================================================
-- STEP 1: CREATE TABLE TABEL INDUK (tanpa FK)
-- =========================================================

CREATE TABLE IF NOT EXISTS institusi (
    id_institusi INT AUTO_INCREMENT PRIMARY KEY,
    nama         VARCHAR(150) NOT NULL,
    alamat       VARCHAR(255) NULL,
    logo_path    VARCHAR(255) NULL
);

CREATE TABLE IF NOT EXISTS kategori (
    id_kategori   INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(150) NOT NULL
);

-- =========================================================
-- STEP 3: ALTER TABLE seminar (tambah FK kategori + kolom baru)
-- =========================================================

ALTER TABLE seminar
    ADD COLUMN id_kategori INT NULL,
    ADD COLUMN pembicara VARCHAR(150) NULL,
    ADD COLUMN mode VARCHAR(50) NULL,
    ADD COLUMN lokasi_atau_link VARCHAR(255) NULL,
    ADD COLUMN banner_path VARCHAR(255) NULL;

ALTER TABLE seminar
    ADD CONSTRAINT fk_seminar_kategori
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori) ON DELETE SET NULL;

-- =========================================================
-- STEP 4: CREATE TABLE TABEL ANAK BARU
-- =========================================================

CREATE TABLE IF NOT EXISTS detail_pendaftaran (
    id_detail      INT AUTO_INCREMENT PRIMARY KEY,
    id_pendaftaran INT NOT NULL,
    nama_peserta   VARCHAR(150) NOT NULL,
    email_peserta  VARCHAR(150) NOT NULL,
    no_telepon     VARCHAR(20) NULL,
    kode_booking   VARCHAR(50) NOT NULL UNIQUE,
    qr_data        TEXT NULL,
    FOREIGN KEY (id_pendaftaran) REFERENCES pendaftaran(id_pendaftaran) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS audit_log (
    id_log     INT AUTO_INCREMENT PRIMARY KEY,
    id_user    INT NULL,
    aksi       VARCHAR(100) NOT NULL,
    entitas    VARCHAR(50) NULL,
    id_entitas VARCHAR(100) NULL,
    waktu      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    keterangan TEXT NULL,
    FOREIGN KEY (id_user) REFERENCES user(id_user) ON DELETE SET NULL
);

-- =========================================================
-- STEP 5: ALTER TABLE TABEL YANG SUDAH ADA (kolom tambahan)
-- =========================================================

-- Menambahkan kolom pelengkap presensi tanpa mengganggu kolom waktu asli Rafi
ALTER TABLE presensi
    ADD COLUMN dicatat_oleh INT NULL;

-- Menambahkan kolom pelengkap sertifikat sesuai PRD resmi
ALTER TABLE sertifikat
    ADD COLUMN nomor_sertifikat VARCHAR(50) NULL;

-- Menambahkan kolom pelengkap pembayaran tanpa menghapus data pembayaran lama Rafi
ALTER TABLE pembayaran
    ADD COLUMN status_refund ENUM('TIDAK', 'DALAM_PROSES', 'SELESAI') DEFAULT 'TIDAK';