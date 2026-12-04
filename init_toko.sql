CREATE TABLE pelanggan (
    id_pelanggan INT PRIMARY KEY,
    nama VARCHAR(80) NOT NULL,
    kota VARCHAR(40)
);

CREATE TABLE produk (
    id_produk INT PRIMARY KEY,
    nama VARCHAR(80) NOT NULL,
    harga NUMERIC(12,2),
    stok INT
);

CREATE TABLE pesanan (
    id_pesanan INT PRIMARY KEY,
    id_pelanggan INT REFERENCES pelanggan(id_pelanggan),
    tanggal TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(12,2)
);

CREATE TABLE detail_pesanan (
    id_pesanan INT REFERENCES pesanan(id_pesanan),
    id_produk INT REFERENCES produk(id_produk),
    jumlah INT,
    PRIMARY KEY (id_pesanan, id_produk)
);

-- 2. Isi 20 Pelanggan
INSERT INTO pelanggan (id_pelanggan, nama, kota) VALUES
(1, 'Andi Pratama', 'Surabaya'),
(2, 'Budi Santoso', 'Sidoarjo'),
(3, 'Citra Lestari', 'Malang'),
(4, 'Dimas Saputra', 'Gresik'),
(5, 'Eka Putri', 'Surabaya'),
(6, 'Fajar Nugroho', 'Kediri'),
(7, 'Gita Permata', 'Banyuwangi'),
(8, 'Hendra Wijaya', 'Jember'),
(9, 'Indah Kusuma', 'Denpasar'),
(10, 'Joko Susilo', 'Madiun'),
(11, 'Kartika Sari', 'Surabaya'),
(12, 'Lukman Hakim', 'Pasuruan'),
(13, 'Maya Anggraini', 'Mojokerto'),
(14, 'Nanda Rizky', 'Blitar'),
(15, 'Oki Setiawan', 'Probolinggo'),
(16, 'Putri Ayu', 'Surabaya'),
(17, 'Qori Ramadhan', 'Sidoarjo'),
(18, 'Rangga Aditya', 'Malang'),
(19, 'Sari Melati', 'Banyuwangi'),
(20, 'Taufik Hidayat', 'Lamongan');

-- 3. Isi 15 Produk
INSERT INTO produk (id_produk, nama, harga, stok) VALUES
(1, 'Laptop Asus VivoBook', 8500000.00, 25),
(2, 'Mouse Wireless Logitech', 250000.00, 60),
(3, 'Keyboard Mechanical RGB', 550000.00, 40),
(4, 'Monitor LED 24 Inch', 1850000.00, 30),
(5, 'Headset Gaming', 420000.00, 45),
(6, 'SSD NVMe 512GB', 680000.00, 50),
(7, 'RAM DDR4 16GB', 520000.00, 55),
(8, 'Webcam Full HD 1080p', 350000.00, 35),
(9, 'Flashdisk 64GB USB 3.0', 95000.00, 100),
(10, 'Router WiFi Dual Band', 480000.00, 28),
(11, 'Powerbank 20000mAh', 310000.00, 42),
(12, 'Kabel HDMI 2 Meter', 65000.00, 80),
(13, 'Cooling Pad Laptop', 175000.00, 38),
(14, 'Speaker Bluetooth Mini', 220000.00, 48),
(15, 'Tas Ransel Laptop', 290000.00, 33);

-- 4. Isi 30 Pesanan Awal
INSERT INTO pesanan (id_pesanan, id_pelanggan, total) VALUES
(1, 1, 8500000.00), (2, 2, 500000.00), (3, 3, 550000.00), (4, 4, 1850000.00), (5, 5, 840000.00),
(6, 6, 680000.00), (7, 7, 1040000.00), (8, 8, 350000.00), (9, 9, 190000.00), (10, 10, 480000.00),
(11, 11, 620000.00), (12, 12, 130000.00), (13, 13, 175000.00), (14, 14, 440000.00), (15, 15, 290000.00),
(16, 16, 8750000.00), (17, 17, 800000.00), (18, 18, 2270000.00), (19, 19, 1360000.00), (20, 20, 870000.00),
(21, 1, 445000.00), (22, 3, 790000.00), (23, 5, 375000.00), (24, 7, 395000.00), (25, 9, 510000.00),
(26, 11, 900000.00), (27, 13, 615000.00), (28, 15, 1850000.00), (29, 17, 680000.00), (30, 19, 550000.00);

-- 5. Isi Detail Pesanan (untuk 30 pesanan awal)
INSERT INTO detail_pesanan (id_pesanan, id_produk, jumlah) VALUES
(1, 1, 1), (2, 2, 2), (3, 3, 1), (4, 4, 1), (5, 5, 2),
(6, 6, 1), (7, 7, 2), (8, 8, 1), (9, 9, 2), (10, 10, 1),
(11, 11, 2), (12, 12, 2), (13, 13, 1), (14, 14, 2), (15, 15, 1),
(16, 1, 1), (16, 2, 1), (17, 2, 1), (17, 3, 1), (18, 4, 1), (18, 5, 1),
(19, 6, 2), (20, 7, 1), (20, 8, 1), (21, 8, 1), (21, 9, 1),
(22, 10, 1), (22, 11, 1), (23, 11, 1), (23, 12, 1), (24, 12, 1), (24, 13, 1),
(25, 14, 1), (25, 15, 1), (26, 2, 1), (26, 12, 10), (27, 9, 1), (27, 7, 1),
(28, 4, 1), (29, 6, 1), (30, 3, 1);