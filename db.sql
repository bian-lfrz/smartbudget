CREATE TABLE role (
    id_role SERIAL PRIMARY KEY,
    nama_role VARCHAR(20) NOT NULL UNIQUE
);


CREATE TABLE pengguna (
    id_pengguna SERIAL PRIMARY KEY,
    id_role INTEGER NOT NULL REFERENCES role(id_role),
    id_orang_tua INTEGER NULL REFERENCES pengguna(id_pengguna) ON DELETE SET NULL,
    nama_pengguna VARCHAR(50) NOT NULL UNIQUE,
    kata_sandi VARCHAR(100) NOT NULL,
    kode_hubung VARCHAR(50) NULL,
    batas_pengeluaran NUMERIC(15, 2) NULL,
    dibuat_pada TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    password_diubah BOOLEAN NOT NULL DEFAULT FALSE
);


CREATE TABLE pemasukan (
    id_pemasukan SERIAL PRIMARY KEY,
    id_pengguna INTEGER NOT NULL REFERENCES pengguna(id_pengguna) ON DELETE CASCADE,
    tanggal_transaksi DATE NOT NULL,
    nominal NUMERIC(15, 2) NOT NULL CHECK (nominal > 0),
    sumber VARCHAR(100) NOT NULL,
    dibuat_pada TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE pengeluaran (
    id_pengeluaran SERIAL PRIMARY KEY,
    id_pengguna INTEGER NOT NULL REFERENCES pengguna(id_pengguna) ON DELETE CASCADE,
    tanggal_transaksi DATE NOT NULL,
    nominal NUMERIC(15, 2) NOT NULL CHECK (nominal > 0),
    kategori VARCHAR(100) NOT NULL,
    deskripsi TEXT NOT NULL,
    komentar_orang_tua TEXT NULL,
    dibuat_pada TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE anggaran (
    id_anggaran SERIAL PRIMARY KEY,
    id_pengguna INTEGER NOT NULL REFERENCES pengguna(id_pengguna) ON DELETE CASCADE,
    kategori VARCHAR(100) NOT NULL,
    awal_bulan DATE NOT NULL,
    batas_nominal NUMERIC(15, 2) NOT NULL CHECK (batas_nominal > 0),
    periode VARCHAR(15) NOT NULL DEFAULT 'bulanan' CHECK (periode IN ('harian', 'mingguan', 'bulanan')),
    UNIQUE (id_pengguna, kategori, awal_bulan)
);



INSERT INTO role (id_role, nama_role) VALUES
    (1, 'mahasiswa'),
    (2, 'orang_tua');