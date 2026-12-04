# Praktikum Sistem Basis Data: Backup & Restore Database Toko (PostgreSQL)

**Mata Kuliah:** Sistem Basis Data (CAK2CAB3)  
**Program Studi:** S1 Informatika – Telkom University Surabaya  
**DBMS:** PostgreSQL 14+ (Diuji pada PostgreSQL 16)  
**Kelompok:** Kelompok 3  

---

## 📋 Daftar Anggota & Pembagian Tugas (3 Orang)
*(Silakan lengkapi Nama dan NIM masing-masing anggota sebelum dikumpulkan)*

1. **[Nama Anggota 1]** (`[NIM]`) – Pembukaan, Penjelasan Skema & Inisialisasi Data Awal (`init_toko.sql`)
2. **[Nama Anggota 2]** (`[NIM]`) – Demonstrasi *Full Backup* (`toko_full.dump`), Penambahan Transaksi (`tambah_10_pesanan.sql`), & *Backup* Perubahan (`toko_perubahan.dump`)
3. **[Nama Anggota 3]** (`[NIM]`) – Simulasi Bencana (`DROP DATABASE`), Pemulihan Bertahap (`pg_restore` Full + Perubahan), Verifikasi Data & Penutup

---

## 📂 Struktur Isi File (`tugaskelompok.zip`)

| No. | Nama File | Ukuran | Deskripsi |
| :--- | :--- | :--- | :--- |
| 1. | `init_toko.sql` | 3,49 KB | Skrip DDL pembuatan 4 tabel utama (`pelanggan`, `produk`, `pesanan`, `detail_pesanan`) beserta DML data awal (20 pelanggan, 15 produk, dan 30 pesanan awal). |
| 2. | `tambah_10_pesanan.sql` | 478 B | Skrip DML simulasi transaksi baru berupa penambahan 10 pesanan (`id_pesanan` 31–40) beserta detail pesanannya. |
| 3. | `toko_full.dump` | 6,69 KB | File *backup* penuh (*custom format* `pg_dump -Fc`) yang merekam kondisi awal database setelah `init_toko.sql` dijalankan (total 30 pesanan). |
| 4. | `toko_perubahan.dump` | 4,38 KB | File *backup* perubahan/lanjutan setelah `tambah_10_pesanan.sql` dijalankan (total 40 pesanan). |
| 5. | `README.md` | — | Dokumentasi panduan teknis, langkah pengujian, serta naskah demonstrasi video. |

---

## 🚀 Panduan Teknis Menjalankan Proyek (PostgreSQL 16)

### 1. Persiapan PATH PostgreSQL (Windows PowerShell)
Pastikan folder `bin` PostgreSQL sudah terdaftar di sesi PowerShell Anda agar perintah `psql`, `pg_dump`, dan `pg_restore` dapat dikenali:
```powershell
$env:Path += ";C:\Program Files\PostgreSQL\16\bin"
```

### 2. Inisialisasi Database & Data Awal (`init_toko.sql`)
Buat database baru bernama `toko` dan jalankan skrip inisialisasi awal:
```powershell
psql -U postgres -c "DROP DATABASE IF EXISTS toko;"
psql -U postgres -c "CREATE DATABASE toko;"
psql -U postgres -d toko -f init_toko.sql
```
Verifikasi jumlah baris awal (harus berjumlah `30` pesanan):
```powershell
psql -U postgres -d toko -c "SELECT COUNT(*) AS total_pesanan_awal FROM pesanan;"
```

### 3. Membuat Full Backup (`toko_full.dump`)
Simpan kondisi awal database ke dalam format biner terkompresi (`-Fc`):
```powershell
pg_dump -U postgres -Fc -d toko -f toko_full.dump
```

### 4. Simulasi Transaksi Baru & Backup Perubahan (`tambah_10_pesanan.sql` & `toko_perubahan.dump`)
Tambahkan 10 transaksi pesanan baru (`id_pesanan` 31 s.d. 40), cek jumlah baris menjadi `40`, lalu buat *dump* perubahan:
```powershell
psql -U postgres -d toko -f tambah_10_pesanan.sql
psql -U postgres -d toko -c "SELECT COUNT(*) AS total_pesanan_baru FROM pesanan;"
pg_dump -U postgres -Fc -d toko -f toko_perubahan.dump
```

### 5. Simulasi Bencana & Pemulihan Database (`pg_restore`)
Hapus database `toko` untuk mensimulasikan kerusakan sistem, buat ulang database kosong, lalu lakukan pemulihan:
```powershell
psql -U postgres -c "DROP DATABASE IF EXISTS toko;"
psql -U postgres -c "CREATE DATABASE toko;"

# Tahap 1: Restore dari kondisi awal (30 pesanan)
pg_restore -U postgres -d toko toko_full.dump
psql -U postgres -d toko -c "SELECT COUNT(*) AS setelah_restore_full FROM pesanan;"

# Tahap 2: Restore dengan --clean --if-exists dari toko_perubahan.dump (kembali utuh 40 pesanan)
pg_restore -U postgres --clean --if-exists -d toko toko_perubahan.dump
psql -U postgres -d toko -c "SELECT COUNT(*) AS setelah_restore_perubahan FROM pesanan;"
```

---

## 🎬 Panduan Action & Naskah Video Demo (3 Anggota | Maks. 7 Menit)

> **Persiapan Sebelum Rekam:**
> * Perbesar ukuran font terminal PowerShell / `psql` ke ukuran **16–18** agar seluruh perintah dan output angka baris (`30` dan `40`) terlihat jelas.
> * Siapkan seluruh perintah di notepad/editor agar tinggal *copy-paste* tanpa salah ketik (*typo*).
> * Ketiga anggota kelompok bergantian tampil/*share screen* dan menjelaskan bagian masing-masing.

---

### SEGMEN 1: Pembukaan, Skema & Inisialisasi Data Awal (00:00 – 02:00)
**Pemeran:** Anggota 1  

#### 🖥️ ACTION (Yang Ditampilkan di Layar):
1. Tampilkan sekilas isi `init_toko.sql` di editor (sorot 4 tabel: `pelanggan`, `produk`, `pesanan`, `detail_pesanan`).
2. Di PowerShell, jalankan pembuatan database `toko` dan impor data awal:
   ```powershell
   psql -U postgres -c "DROP DATABASE IF EXISTS toko;"
   psql -U postgres -c "CREATE DATABASE toko;"
   psql -U postgres -d toko -f init_toko.sql
   psql -U postgres -d toko -c "SELECT COUNT(*) AS total_pesanan FROM pesanan;"
   ```
   *(Sorot hasil output `total_pesanan = 30`).*

#### 🎙️ YANG DIBACA & DIJELASKAN:
> "Assalamualaikum warahmatullahi wabarakatuh. Halo semuanya, kami dari Kelompok 3 mata kuliah Sistem Basis Data Telkom University Surabaya. Perkenalkan saya [Nama Anggota 1], bersama kedua rekan saya [Nama Anggota 2] dan [Nama Anggota 3].  
> Pada video ini kami akan mendemonstrasikan proses **Backup dan Restore Database** pada studi kasus **Database Toko** menggunakan utilitas `pg_dump` dan `pg_restore` di PostgreSQL 16.  
> Pertama, saya akan menyiapkan struktur database yang terdiri dari 4 tabel berelasi yaitu `pelanggan`, `produk`, `pesanan`, dan `detail_pesanan` melalui skrip `init_toko.sql`. Setelah skrip dijalankan, kita cek jumlah baris pada tabel `pesanan` dan terlihat database `toko` memiliki kondisi awal sebanyak **20 pelanggan**, **15 produk**, dan **30 data pesanan**. Selanjutnya akan dilanjutkan oleh rekan saya."

---

### SEGMEN 2: Full Backup, Penambahan Transaksi Baru & Backup Perubahan (02:00 – 04:15)
**Pemeran:** Anggota 2  

#### 🖥️ ACTION (Yang Ditampilkan di Layar):
1. Jalankan perintah *full backup* pertama:
   ```powershell
   pg_dump -U postgres -Fc -d toko -f toko_full.dump
   dir *.dump
   ```
2. Tampilkan sekilas isi `tambah_10_pesanan.sql`, lalu jalankan ke database `toko`:
   ```powershell
   psql -U postgres -d toko -f tambah_10_pesanan.sql
   psql -U postgres -d toko -c "SELECT COUNT(*) AS total_pesanan FROM pesanan;"
   ```
   *(Sorot hasil output `total_pesanan` bertambah dari `30` menjadi `40`).*
3. Buat file *backup* kedua setelah adanya tambahan 10 pesanan:
   ```powershell
   pg_dump -U postgres -Fc -d toko -f toko_perubahan.dump
   dir *.dump
   ```

#### 🎙️ YANG DIBACA & DIJELASKAN:
> "Terima kasih. Saya [Nama Anggota 2] akan melanjutkan ke tahap pencadangan atau *backup*. Pertama, kita lakukan *backup* penuh terhadap kondisi awal database menggunakan perintah `pg_dump -Fc` ke dalam file `toko_full.dump`. Format *custom* (`-Fc`) dipilih karena terkompresi dan mendukung pemulihan selektif menggunakan `pg_restore`.  
> Selanjutnya, kita simulasikan aktivitas operasional toko di mana masuk **10 transaksi pesanan baru** dengan `id_pesanan` 31 hingga 40 melalui skrip `tambah_10_pesanan.sql`. Setelah skrip dijalankan, jumlah data pada tabel `pesanan` bertambah dari 30 menjadi **40 baris**.  
> Karena ada 10 transaksi baru yang belum tercatat di *backup* pertama, kita lakukan pencadangan kembali ke dalam file `toko_perubahan.dump`. Sekarang kita punya dua *restore point*: `toko_full.dump` dengan 30 pesanan, dan `toko_perubahan.dump` dengan 40 pesanan. Selanjutnya proses simulasi bencana dan pemulihan akan dijelaskan oleh rekan saya."

---

### SEGMEN 3: Simulasi Bencana, Pemulihan Bertahap (`pg_restore`) & Penutup (04:15 – 06:30)
**Pemeran:** Anggota 3  

#### 🖥️ ACTION (Yang Ditampilkan di Layar):
1. Simulasikan bencana/kehilangan data dengan menghapus database `toko`:
   ```powershell
   psql -U postgres -c "DROP DATABASE toko;"
   psql -U postgres -c "\l toko"
   ```
   *(Tunjukkan bahwa database `toko` sudah hilang dari daftar database).*
2. Buat kembali database `toko` yang kosong, lalu pulihkan dulu dari `toko_full.dump`:
   ```powershell
   psql -U postgres -c "CREATE DATABASE toko;"
   pg_restore -U postgres -d toko toko_full.dump
   psql -U postgres -d toko -c "SELECT COUNT(*) AS setelah_restore_full FROM pesanan;"
   ```
   *(Sorot jumlah pesanan kembali ke `30`).*
3. Pulihkan kondisi terbaru dari `toko_perubahan.dump` menggunakan opsi `--clean --if-exists`:
   ```powershell
   pg_restore -U postgres --clean --if-exists -d toko toko_perubahan.dump
   psql -U postgres -d toko -c "SELECT COUNT(*) AS setelah_restore_perubahan FROM pesanan;"
   psql -U postgres -d toko -c "SELECT * FROM pesanan WHERE id_pesanan >= 38;"
   ```
   *(Sorot jumlah pesanan kembali utuh `40` dan data pesanan 38–40 tampil lengkap).*

#### 🎙️ YANG DIBACA & DIJELASKAN:
> "Terima kasih. Saya [Nama Anggota 3] akan mendemonstrasikan simulasi kehilangan data dan proses pemulihannya (*restore*). Kita simulasikan skenario kegagalan sistem atau kesalahan manusia di mana database `toko` terhapus secara tidak sengaja menggunakan perintah `DROP DATABASE toko;`. Terlihat database `toko` sudah hilang dari server.  
> Untuk memulihkannya, pertama kita buat ulang database `toko` yang masih kosong, lalu kita pulihkan dari `toko_full.dump` menggunakan `pg_restore`. Terlihat ke-30 data pesanan awal berhasil kembali.  
> Namun untuk mengembalikan 10 transaksi terakhir agar tidak ada data yang hilang, kita jalankan `pg_restore` dengan parameter `--clean --if-exists` menggunakan file `toko_perubahan.dump`. Hasil pengecekan menunjukkan jumlah pesanan kini kembali lengkap menjadi **40 baris**, dan transaksi terakhir (`id_pesanan` 38 sampai 40) berhasil dipulihkan secara utuh tanpa kerusakan relasi.  
> Sekian demonstrasi *Backup dan Restore* database dari Kelompok 3. Terima kasih atas perhatiannya, wassalamualaikum warahmatullahi wabarakatuh."
