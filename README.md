# SmartBudget

Aplikasi pengelolaan keuangan bulanan mahasiswa berbasis Terminal yang dibangun menggunakan Python dan PostgreSQL. Sistem ini menghubungkan akun mahasiswa dengan akun orang tua untuk pencatatan pemasukan dan pengeluaran, pembatasan anggaran kategori, serta pemantauan keuangan secara terintegrasi.

## Struktur Direktori

```text
smartbudget/
├── app.py                    # Untuk Menjalankan Aplikasi
├── auth.py                   # Autentikasi (Login & Registrasi)
├── dashboard_mahasiswa.py    # Fitur utama mahasiswa
├── dashboard_orangtua.py     # Pemantauan, batas bulanan, & komentar orang tua
├── ui.py                     # Komponen antarmuka UI, validasi, & ganti password
├── database.py               # Modul koneksi database PostgreSQL
├── style.tcss                # Stylesheet antarmuka terminal
├── db.sql                    # Skrip DDL & DML master role database
├── requirements.txt          # Daftar library Python yang dibutuhkan
└── README.md                 # Dokumentasi instalasi dan penggunaan
```

---

## 1. Spesifikasi Minimum & Prasyarat Environment

### A. Windows
**Spesifikasi Perangkat Keras Minimum:**
- Prosesor: 2 Core
- RAM: Minimal 2 GB (direkomendasikan 4 GB untuk menjalankan layanan Windows dan PostgreSQL secara bersamaan)
- Penyimpanan: Minimal 1 GB ruang kosong (untuk instalasi Python, virtual environment, dan PostgreSQL)

**Prasyarat Perangkat Lunak:**
- Sistem Operasi: Windows 10 atau Windows 11 (64-bit)
- Python: Versi 3.10 atau lebih baru (direkomendasikan Python 3.11+)
- Database: PostgreSQL versi 14 atau lebih baru
- Terminal Emulator: Windows Terminal (direkomendasikan), PowerShell, atau Command Prompt (CMD)
- Alat Pengelola Database (Opsional): psql atau pgAdmin 4

### B. Linux
**Spesifikasi Perangkat Keras Minimum:**
- Prosesor: 1 Core CPU / 1 vCPU (1.0 GHz, arsitektur x86_64 / ARM64)
- RAM: Minimal 1 GB (direkomendasikan 2 GB untuk versi UI atau GUI)
- Penyimpanan: Minimal 500 MB ruang kosong (untuk Python, virtual environment, dan PostgreSQL)

**Prasyarat Perangkat Lunak:**
- Sistem Operasi: Ubuntu 22.04 / 24.04 LTS, Debian 11/12, atau distribusi Linux terbaru lainnya (Server maupun Desktop)
- Python: Versi 3.10 atau lebih baru (direkomendasikan Python 3.11+)
- Database: PostgreSQL versi 14 atau lebih baru
- Terminal Emulator: GNOME Terminal, Konsole, Alacritty, atau klien SSH (OpenSSH / PuTTY)
- Alat Pengelola Database (Opsional): psql (CLI bawaan PostgreSQL) atau pgAdmin 4

---

## 2. Konfigurasi Database dan Environment

### A. Pastikan Layanan PostgreSQL Aktif
- **Windows:**
  1. Tekan `Win + R`, ketik `services.msc`, lalu tekan **Enter**.
  2. Cari layanan `postgresql-x64-xx` (sesuai versi terpasang) dan pastikan statusnya **Running**.

- **Linux:**
  ```bash
  sudo systemctl enable --now postgresql
  sudo systemctl status postgresql
  ```

### B. Buat Database
- **Windows (via psql atau Query Tool pgAdmin 4):**
  ```sql
  CREATE DATABASE smartbudget;
  ```

- **Linux (via Terminal):**
  ```bash
  sudo -u postgres psql -c "CREATE DATABASE smartbudget;"
  ```

### C. Sesuaikan Koneksi Database pada `database.py`
Buka file `database.py` dan sesuaikan parameter koneksi PostgreSQL (`host`, `database`, `user`, `password`, `port`) dengan konfigurasi di perangkat Anda:

```python
import psycopg2

def connectDB():
    try:
        conn = psycopg2.connect(
            host="localhost",
            database="smartbudget",
            user="postgres",
            password="password_postgres_anda",
            port="5432"
        )
        cur = conn.cursor()
        return conn, cur
    except Exception as e:
        print(f"Koneksi database gagal: {e}")
        return None, None
```

---

## 3. Instalasi Dependency

Seluruh daftar library Python yang dibutuhkan (`textual` dan `psycopg2-binary`) sudah tercatat di dalam file **`requirements.txt`**.

### Windows (PowerShell / CMD)
```powershell
git clone https://github.com/bian-lfrz/smartbudget.git
cd smartbudget
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

### Linux (Ubuntu / Debian)
```bash
sudo apt update && sudo apt install git python3-venv python3-pip -y
git clone https://github.com/bian-lfrz/smartbudget.git
cd smartbudget
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

---

## 4. Inisialisasi Database dan Data Awal

Jalankan file **`db.sql`** yang ada di dalam folder proyek untuk membuat semua tabel (DDL) beserta data master role wajib (`mahasiswa` dan `orang_tua`) (DML).

### Windows (via psql)
```powershell
psql -U postgres -d smartbudget -f db.sql
```
> **Alternatif GUI:** Buka database `smartbudget` di **pgAdmin 4** -> klik **Query Tool** -> buka file `db.sql` -> tekan **F5**.

### Linux (via Terminal)
```bash
sudo -u postgres psql -d smartbudget -f db.sql
```

---

## 5. Cara Menjalankan Aplikasi

Perbesar jendela terminal (layar penuh / maximize) sebelum menjalankan aplikasi agar tampilan kartu ringkasan, grafik, dan tabel terlihat rapi.

### Windows
```powershell
.venv\Scripts\activate
python app.py
```

### Linux
```bash
source .venv/bin/activate
LANG=C.UTF-8 python app.py
```

> Untuk keluar dari aplikasi, klik tombol **Logout** di pojok kanan atas layar atau tekan `Ctrl + C` / `Ctrl + Q` pada terminal.

---

## 6. Informasi Akun untuk Pengujian Setiap Role

Karena `db.sql` hanya berisi data master `role` (tanpa data dummy), pembuatan akun pengujian untuk kedua role bisa langsung dilakukan lewat fitur registrasi di dalam aplikasi:

1. Jalankan aplikasi (`python app.py`), lalu pada halaman awal klik tombol **Daftar Mahasiswa**.
2. Masukkan username (minimal 3 karakter, tidak boleh hanya angka, tanpa spasi) dan password (minimal 4 karakter tanpa spasi), contohnya:
   - **Username:** `bian`
   - **Password:** `bian1234`
3. Klik tombol **Daftar + Akun Ortu**.
4. Sistem akan otomatis membuatkan akun **Mahasiswa** sekaligus akun **Orang Tua** yang terhubung (`ortu_bian`) beserta password awalnya (muncul di notifikasi pendaftaran dan di tab **Akun Orang Tua** pada Dashboard Mahasiswa sampai orang tua mengganti passwordnya).

| Role | Format Akun | Cara Mendapatkan Akun | Fitur yang Bisa Diuji |
| :--- | :--- | :--- | :--- |
| **Mahasiswa** | Sesuai input registrasi (contoh: `bian` / `bian1234`) | Daftar lewat tombol **Daftar Mahasiswa** di halaman awal. | Mencatat pemasukan & pengeluaran, mengatur batas anggaran kategori (harian/mingguan/bulanan), filter laporan & grafik, hapus transaksi, melihat info akun orang tua, dan ganti password. |
| **Orang Tua** | `ortu_<username>` dengan password acak (contoh: `ortu_bian` / `ortu4821`) | Dibuat otomatis saat mahasiswa memilih **Daftar + Akun Ortu** atau lewat tab **Akun Orang Tua**. | Memantau pemasukan, pengeluaran, sisa saldo, dan grafik pengeluaran mahasiswa, mengatur batas pengeluaran bulanan mahasiswa, mengirim komentar pada transaksi pengeluaran, dan ganti password. |