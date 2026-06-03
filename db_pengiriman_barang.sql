CREATE DATABASE db_pengiriman_barang;
USE db_pengiriman_barang;

-- TABEL MASTER (7 TABEL)

CREATE TABLE user_login (
    id_user VARCHAR(12) PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    PASSWORD VARCHAR(100) NOT NULL,
    ROLE ENUM('admin', 'pelanggan', 'kurir') NOT NULL
);

CREATE TABLE pelanggan (
    id_pelanggan VARCHAR(12) PRIMARY KEY,
    id_user VARCHAR(12) NOT NULL, 
    nama_pelanggan VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    no_telp VARCHAR(15),
    alamat TEXT,
    tanggal_daftar DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_user) REFERENCES user_login(id_user) ON DELETE CASCADE
);

CREATE TABLE kategori (
    id_kategori VARCHAR(12) PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL,
    deskripsi TEXT
);

CREATE TABLE barang (
    id_barang VARCHAR(12) PRIMARY KEY,
    nama_barang VARCHAR(100) NOT NULL,
    berat_gram INT NOT NULL,
    harga DECIMAL(15,2) NOT NULL,
    id_kategori VARCHAR(12),
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori) ON DELETE RESTRICT
);

CREATE TABLE gudang (
    id_gudang VARCHAR(12) PRIMARY KEY,
    nama_gudang VARCHAR(100) NOT NULL,
    lokasi TEXT NOT NULL
);

CREATE TABLE stok_gudang (
    id_stok INT AUTO_INCREMENT PRIMARY KEY,
    id_barang VARCHAR(12) NOT NULL,
    id_gudang VARCHAR(12) NOT NULL,
    jumlah_stok INT DEFAULT 0,
    FOREIGN KEY (id_barang) REFERENCES barang(id_barang) ON DELETE RESTRICT,
    FOREIGN KEY (id_gudang) REFERENCES gudang(id_gudang) ON DELETE RESTRICT
);

CREATE TABLE kurir (
    id_kurir VARCHAR(12) PRIMARY KEY,
    id_user VARCHAR(12) NOT NULL,
    nama_kurir VARCHAR(100) NOT NULL,
    no_telp VARCHAR(15),
    kendaraan VARCHAR(50),
    status_kurir ENUM('Tersedia', 'Mengirim', 'Offline') DEFAULT 'Offline',
    FOREIGN KEY (id_user) REFERENCES user_login(id_user) ON DELETE CASCADE
);

-- TABEL TRANSAKSI (5 TABEL)

CREATE TABLE pesanan (
    id_pesanan INT AUTO_INCREMENT PRIMARY KEY, 
    id_pelanggan VARCHAR(12) NOT NULL,
    tanggal_pesanan DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_harga DECIMAL(15,2) NOT NULL,
    status_pesanan ENUM('Diproses', 'Dikirim', 'Selesai', 'Dibatalkan') DEFAULT 'Diproses',
    FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan) ON DELETE RESTRICT
);

CREATE TABLE detail_pesanan (
    id_detail INT AUTO_INCREMENT PRIMARY KEY,
    id_pesanan INT NOT NULL,
    id_barang VARCHAR(12) NOT NULL,
    harga_satuan DECIMAL(15,2) NOT NULL, 
    jumlah INT NOT NULL,
    subtotal DECIMAL(15,2) NOT NULL, 
    FOREIGN KEY (id_pesanan) REFERENCES pesanan(id_pesanan) ON DELETE CASCADE,
    FOREIGN KEY (id_barang) REFERENCES barang(id_barang) ON DELETE RESTRICT
);

CREATE TABLE pembayaran (
    id_pembayaran INT AUTO_INCREMENT PRIMARY KEY,
    id_pesanan INT NOT NULL, 
    metode_pembayaran VARCHAR(50) NOT NULL,
    tanggal_bayar DATETIME DEFAULT CURRENT_TIMESTAMP,
    jumlah_bayar DECIMAL(15,2) NOT NULL,
    status_pembayaran ENUM('Pending', 'Lunas', 'Gagal') DEFAULT 'Pending',
    FOREIGN KEY (id_pesanan) REFERENCES pesanan(id_pesanan) ON DELETE CASCADE
);

CREATE TABLE pengiriman (
    id_pengiriman INT AUTO_INCREMENT PRIMARY KEY,
    id_pesanan INT NOT NULL, 
    id_kurir VARCHAR(12) NULL,
    alamat_tujuan TEXT NOT NULL,
    ongkir DECIMAL(15,2) NOT NULL,
    tanggal_kirim DATETIME NULL,
    tanggal_terima DATETIME NULL,
    status_pengiriman ENUM('Diproses', 'Dikirim', 'Selesai') DEFAULT 'Diproses',
    FOREIGN KEY (id_pesanan) REFERENCES pesanan(id_pesanan) ON DELETE CASCADE,
    FOREIGN KEY (id_kurir) REFERENCES kurir(id_kurir) ON DELETE SET NULL
);

CREATE TABLE retur_barang (
    id_retur INT AUTO_INCREMENT PRIMARY KEY,
    id_detail INT NOT NULL,
    jumlah_retur INT NOT NULL,
    alasan TEXT NOT NULL,
    tanggal_retur DATETIME DEFAULT CURRENT_TIMESTAMP,
    status_retur ENUM('Menunggu', 'Diproses', 'Selesai', 'Ditolak') DEFAULT 'Menunggu',
    FOREIGN KEY (id_detail) REFERENCES detail_pesanan(id_detail) ON DELETE CASCADE
);


INSERT INTO user_login VALUES
('US001','admin1','pass123','admin'),('US002','admin2','pass123','admin'),
('US003','andi','pass123','pelanggan'),('US004','budi','pass123','pelanggan'),
('US005','citra','pass123','pelanggan'),('US006','dewi','pass123','pelanggan'),
('US007','eko','pass123','pelanggan'),('US008','fajar','pass123','pelanggan'),
('US009','gina','pass123','pelanggan'),('US010','hendra','pass123','pelanggan'),
('US011','indah','pass123','pelanggan'),('US012','joko','pass123','pelanggan'),
('US013','kevin','pass123','pelanggan'),('US014','lina','pass123','pelanggan'),
('US015','maya','pass123','pelanggan'),('US016','nanda','pass123','pelanggan'),
('US017','oscar','pass123','pelanggan'),('US018','putri','pass123','pelanggan'),
('US019','qori','pass123','pelanggan'),('US020','roni','pass123','pelanggan'),
('US021','siti','pass123','pelanggan'),('US022','tio','pass123','pelanggan'),
('US023','kurir1','pass123','kurir'),('US024','kurir2','pass123','kurir'),
('US025','kurir3','pass123','kurir'),('US026','kurir4','pass123','kurir'),
('US027','kurir5','pass123','kurir'),('US028','kurir6','pass123','kurir'),
('US029','kurir7','pass123','kurir'),('US030','kurir8','pass123','kurir'),
('US031','kurir9','pass123','kurir'),('US032','kurir10','pass123','kurir'),
('US033','kurir11','pass123','kurir'),('US034','kurir12','pass123','kurir'),
('US035','kurir13','pass123','kurir'),('US036','kurir14','pass123','kurir'),
('US037','kurir15','pass123','kurir'),('US038','kurir16','pass123','kurir'),
('US039','kurir17','pass123','kurir'),('US040','kurir18','pass123','kurir'),
('US041','kurir19','pass123','kurir'),('US042','kurir20','pass123','kurir');


INSERT INTO pelanggan VALUES
('PL001','US003','Andi Saputra','andi@gmail.com','081111111111','Surabaya','2026-01-01 08:00:00'),
('PL002','US004','Budi Santoso','budi@gmail.com','082222222222','Sidoarjo','2026-01-02 08:00:00'),
('PL003','US005','Citra Dewi','citra@gmail.com','083333333333','Malang','2026-01-03 08:00:00'),
('PL004','US006','Dewi Lestari','dewi@gmail.com','084444444444','Gresik','2026-01-04 08:00:00'),
('PL005','US007','Eko Prasetyo','eko@gmail.com','085555555555','Lamongan','2026-01-05 08:00:00'),
('PL006','US008','Fajar Nugroho','fajar@gmail.com','086666666666','Mojokerto','2026-01-06 08:00:00'),
('PL007','US009','Gina Putri','gina@gmail.com','087777777777','Jombang','2026-01-07 08:00:00'),
('PL008','US010','Hendra Wijaya','hendra@gmail.com','088888888888','Pasuruan','2026-01-08 08:00:00'),
('PL009','US011','Indah Sari','indah@gmail.com','089999999999','Kediri','2026-01-09 08:00:00'),
('PL010','US012','Joko Susilo','joko@gmail.com','081234567890','Madiun','2026-01-10 08:00:00'),
('PL011','US013','Kevin Pratama','kevin@gmail.com','081111111112','Blitar','2026-01-11 08:00:00'),
('PL012','US014','Lina Marlina','lina@gmail.com','081111111113','Tuban','2026-01-12 08:00:00'),
('PL013','US015','Maya Putri','maya@gmail.com','081111111114','Bojonegoro','2026-01-13 08:00:00'),
('PL014','US016','Nanda Saputri','nanda@gmail.com','081111111115','Probolinggo','2026-01-14 08:00:00'),
('PL015','US017','Oscar Wijaya','oscar@gmail.com','081111111116','Banyuwangi','2026-01-15 08:00:00'),
('PL016','US018','Putri Rahayu','putri@gmail.com','081111111117','Lumajang','2026-01-16 08:00:00'),
('PL017','US019','Qori Anto','qori@gmail.com','081111111118','Situbondo','2026-01-17 08:00:00'),
('PL018','US020','Roni Doan','roni@gmail.com','081111111119','Bondowoso','2026-01-18 08:00:00'),
('PL019','US021','Siti Aminah','siti@gmail.com','081111111120','Pacitan','2026-01-19 08:00:00'),
('PL020','US022','Tio Nugraha','tio@gmail.com','081111111121','Ponorogo','2026-01-20 08:00:00');


INSERT INTO kategori VALUES
('KT001','Elektronik','Gawai, perangkat pintar, kabel, dan peralatan elektronik.'),
('KT002','Fashion','Pakaian pria, wanita, jaket, dan busana muslim.'),
('KT003','Makanan','Camilan, makanan kering, bahan pokok, dan makanan beku.'),
('KT004','Minuman','Kopi, teh, susu, jus, dan minuman kemasan lainnya.'),
('KT005','Furniture','Meja, kursi, lemari, tempat tidur, dan perabotan kayu.'),
('KT006','Otomotif','Suku cadang motor, oli, helm, dan aksesoris kendaraan.'),
('KT007','ATK','Alat tulis kantor, buku catatan, kertas, dan perlengkapan sekolah.'),
('KT008','Gaming','Konsol game, mouse macro, keyboard mekanikal, dan aksesoris.'),
('KT009','Kesehatan','Suplemen, vitamin, obat ringan, masker, dan alat medis pribadi.'),
('KT010','Olahraga','Sepatu olahraga, pakaian gym, raket, bola, dan alat fitness.'),
('KT011','Peralatan Rumah','Alat dapur, kompor gas, sapu, deterjen, dan organisasi rumah.'),
('KT012','Aksesoris','Kacamata, perhiasan, jam tangan, ikat pinggang, dan dompet.'),
('KT013','Handphone','Smartphone Android, iPhone, tablet, dan aksesoris ponsel.'),
('KT014','Komputer','Laptop, PC desktop, monitor, komponen hardware, dan software.'),
('KT015','Outdoor','Tenda camping, tas gunung, carrier, sepatu hiking, dan alat survival.'),
('KT016','Buku & Majalah','Novel, buku pelajaran, komik, ensiklopedia, dan majalah.'),
('KT017','Mainan & Hobi','Action figure, gundam, mainan edukasi, dan perlengkapan.'),
('KT018','Kecantikan','Skincare, makeup, kosmetik wajah, produk rambut, dan parfum.'),
('KT019','Ibu & Bayi','Popok, susu formula, pakaian bayi, botol susu, dan stroller.'),
('KT020','Fotografi','Kamera DSLR, mirrorless, lensa, tripod, drone, dan lighting.');


INSERT INTO barang VALUES
('BR001','Laptop Asus',2500,8500000.00,'KT014'),('BR002','Mouse Logitech',500,250000.00,'KT008'),
('BR003','Kursi Gaming',12000,2500000.00,'KT005'),('BR004','Jaket Hoodie',1000,350000.00,'KT002'),
('BR005','Protein Whey',2000,700000.00,'KT009'),('BR006','Sepatu Futsal',1200,500000.00,'KT010'),
('BR007','Ban Motor',4000,450000.00,'KT006'),('BR008','Buku Tulis',300,5000.00,'KT007'),
('BR009','Snack Kentang',200,15000.00,'KT003'),('BR010','Teh Botol',500,7000.00,'KT004'),
('BR011','Kompor Gas',5000,450000.00,'KT011'),('BR012','Headset Gaming',400,350000.00,'KT008'),
('BR013','Power Bank',500,250000.00,'KT012'),('BR014','Samsung Galaxy',600,4500000.00,'KT013'),
('BR015','Tenda Camping',6000,900000.00,'KT015'),('BR10001','Kamera DSLR',1500,7200000.00,'KT020'),
('BR10002','Serum Wajah',100,120000.00,'KT018'),('BR10003','Susu Bayi 400g',450,95000.00,'KT019'),
('BR10004','Robot Gundam HG',600,320000.00,'KT017'),('BR10005','Novel Best Seller',400,89000.00,'KT016');


INSERT INTO gudang VALUES
('GD001','Gudang Surabaya','Surabaya'),('GD002','Gudang Sidoarjo','Sidoarjo'),
('GD003','Gudang Malang','Malang'),('GD004','Gudang Gresik','Gresik'),
('GD005','Gudang Kediri','Kediri'),('GD006','Gudang Mojokerto','Mojokerto'),
('GD007','Gudang Pasuruan','Pasuruan'),('GD008','Gudang Jombang','Jombang'),
('GD009','Gudang Lamongan','Lamongan'),('GD010','Gudang Madiun','Madiun'),
('GD011','Gudang Tuban','Tuban'),('GD012','Gudang Blitar','Blitar'),
('GD013','Gudang Banyuwangi','Banyuwangi'),('GD014','Gudang Probolinggo','Probolinggo'),
('GD015','Gudang Bojonegoro','Bojonegoro'),('GD016','Gudang Jember','Jember'),
('GD017','Gudang Lumajang','Lumajang'),('GD018','Gudang Bondowoso','Bondowoso'),
('GD019','Gudang Situbondo','Situbondo'),('GD020','Gudang Nganjuk','Nganjuk');


INSERT INTO stok_gudang (id_barang, id_gudang, jumlah_stok) VALUES
('BR001','GD001',10),('BR002','GD002',25),('BR003','GD003',5),('BR004','GD004',40),
('BR005','GD005',15),('BR006','GD006',20),('BR007','GD007',12),('BR008','GD008',100),
('BR009','GD009',150),('BR010','GD010',200),('BR011','GD011',8),('BR012','GD012',30),
('BR013','GD013',50),('BR014','GD014',14),('BR015','GD015',7),('BR10001','GD016',6),
('BR10002','GD017',60),('BR10003','GD018',45),('BR10004','GD019',18),('BR10005','GD020',80);


INSERT INTO kurir VALUES
('KR001','US023','Rudi','081100000001','Motor','Tersedia'),
('KR002','US024','Agus','081100000002','Mobil','Mengirim'),
('KR003','US025','Tono','081100000003','Motor','Offline'),
('KR004','US026','Yanto','081100000004','Mobil','Tersedia'),
('KR005','US027','Rian','081100000005','Motor','Mengirim'),
('KR006','US028','Dani','081100000006','Mobil','Tersedia'),
('KR007','US029','Wawan','081100000007','Motor','Offline'),
('KR008','US030','Jamal','081100000008','Mobil','Tersedia'),
('KR009','US031','Bagus','081100000009','Motor','Mengirim'),
('KR010','US032','Iqbal','081100000010','Mobil','Tersedia'),
('KR011','US033','Fikri','081100000011','Motor','Tersedia'),
('KR012','US034','Rama','081100000012','Mobil','Offline'),
('KR013','US035','Rizky','081100000013','Motor','Mengirim'),
('KR014','US036','Yoga','081100000014','Mobil','Tersedia'),
('KR015','US037','Aldi','081100000015','Motor','Mengirim'),
('KR016','US038','Hendra','081100000016','Motor','Tersedia'),
('KR017','US039','Guntur','081100000017','Mobil','Mengirim'),
('KR018','US040','Sholeh','081100000018','Motor','Tersedia'),
('KR019','US041','Aris','081100000019','Motor','Offline'),
('KR020','US042','Zainal','081100000020','Mobil','Tersedia');


INSERT INTO pesanan (id_pelanggan, tanggal_pesanan, total_harga, status_pesanan) VALUES
('PL001','2026-02-01 10:00:00',8750000.00,'Diproses'), 
('PL002','2026-02-02 10:00:00',250000.00,'Dikirim'),
('PL003','2026-02-03 10:00:00',2500000.00,'Selesai'),
('PL004','2026-02-04 10:00:00',495000.00,'Diproses'), 
('PL005','2026-02-05 10:00:00',700000.00,'Dikirim'),
('PL006','2026-02-06 10:00:00',515000.00,'Selesai'), 
('PL007','2026-02-07 10:00:00',450000.00,'Diproses'),
('PL008','2026-02-08 10:00:00',5000.00,'Diproses'),
('PL009','2026-02-09 10:00:00',15000.00,'Selesai'),
('PL010','2026-02-10 10:00:00',7000.00,'Dikirim'),
('PL011','2026-02-11 10:00:00',800000.00,'Diproses'), 
('PL012','2026-02-12 10:00:00',350000.00,'Selesai'),
('PL013','2026-02-13 10:00:00',250000.00,'Diproses'),
('PL014','2026-02-14 10:00:00',5400000.00,'Dikirim'), 
('PL015','2026-02-15 10:00:00',900000.00,'Selesai'),
('PL016','2026-02-16 11:00:00',7200000.00,'Diproses'),
('PL017','2026-02-17 11:00:00',120000.00,'Dikirim'),
('PL018','2026-02-18 11:00:00',279000.00,'Selesai'),  
('PL019','2026-02-19 11:00:00',320000.00,'Diproses'),
('PL020','2026-02-20 11:00:00',89000.00,'Selesai');


INSERT INTO detail_pesanan (id_pesanan, id_barang, harga_satuan, jumlah, subtotal) VALUES
(1,'BR001',8500000.00,1,8500000.00),
(1,'BR002',250000.00,1,250000.00),
(2,'BR002',250000.00,1,250000.00),
(3,'BR003',2500000.00,1,2500000.00),
(4,'BR004',350000.00,1,350000.00),   
(4,'BR013',145000.00,1,145000.00),   
(5,'BR005',700000.00,1,700000.00),
(6,'BR006',500000.00,1,500000.00),   
(6,'BR009',15000.00,1,15000.00),     
(7,'BR007',450000.00,1,450000.00),
(8,'BR008',5000.00,1,5000.00),
(9,'BR009',15000.00,1,15000.00),
(10,'BR010',7000.00,1,7000.00),
(11,'BR011',450000.00,1,450000.00),  
(11,'BR012',350000.00,1,350000.00),  
(12,'BR012',350000.00,1,350000.00),
(13,'BR013',250000.00,1,250000.00),
(14,'BR014',4500000.00,1,4500000.00), 
(14,'BR015',900000.00,1,900000.00),   
(15,'BR015',900000.00,1,900000.00),
(16,'BR10001',7200000.00,1,7200000.00),
(17,'BR10002',120000.00,1,120000.00),
(18,'BR10003',190000.00,2,190000.00),  
(18,'BR10005',89000.00,1,89000.00), 
(19,'BR10004',320000.00,1,320000.00),
(20,'BR10005',89000.00,1,89000.00);


INSERT INTO pembayaran (id_pesanan, metode_pembayaran, tanggal_bayar, jumlah_bayar, status_pembayaran) VALUES
(1,'Transfer Bank','2026-02-01 11:00:00',8750000.00,'Lunas'),
(2,'E-Wallet','2026-02-02 11:00:00',250000.00,'Lunas'),
(3,'COD','2026-02-03 11:00:00',2500000.00,'Lunas'),
(4,'Transfer Bank','2026-02-04 11:00:00',495000.00,'Pending'),
(5,'E-Wallet','2026-02-05 11:00:00',700000.00,'Lunas'),
(6,'COD','2026-02-06 11:00:00',515000.00,'Lunas'),
(7,'Transfer Bank','2026-02-07 11:00:00',450000.00,'Pending'),
(8,'E-Wallet','2026-02-08 11:00:00',5000.00,'Lunas'),
(9,'COD','2026-02-09 11:00:00',15000.00,'Lunas'),
(10,'Transfer Bank','2026-02-10 11:00:00',7000.00,'Lunas'),
(11,'E-Wallet','2026-02-11 11:00:00',800000.00,'Pending'),
(12,'COD','2026-02-12 11:00:00',350000.00,'Lunas'),
(13,'Transfer Bank','2026-02-13 11:00:00',250000.00,'Pending'),
(14,'E-Wallet','2026-02-14 11:00:00',5400000.00,'Lunas'),
(15,'COD','2026-02-15 11:00:00',900000.00,'Lunas'),
(16,'Transfer Bank','2026-02-16 12:00:00',7200000.00,'Lunas'),
(17,'E-Wallet','2026-02-17 12:00:00',120000.00,'Lunas'),
(18,'COD','2026-02-18 12:00:00',279000.00,'Lunas'),
(19,'Transfer Bank','2026-02-19 12:00:00',320000.00,'Pending'),
(20,'E-Wallet','2026-02-20 12:00:00',89000.00,'Lunas');


INSERT INTO pengiriman (id_pesanan, id_kurir, alamat_tujuan, ongkir, tanggal_kirim, tanggal_terima, status_pengiriman) VALUES
(1,'KR001','Surabaya',25000.00,'2026-02-01 13:00:00','2026-02-02 10:00:00','Diproses'),
(2,'KR002','Sidoarjo',15000.00,'2026-02-02 13:00:00','2026-02-03 09:00:00','Dikirim'),
(3,'KR003','Malang',30000.00,'2026-02-03 13:00:00','2026-02-04 12:00:00','Selesai'),
(4,'KR004','Gresik',20000.00,'2026-02-04 13:00:00','2026-02-05 14:00:00','Diproses'),
(5,'KR005','Lamongan',18000.00,'2026-02-05 13:00:00','2026-02-06 11:00:00','Dikirim'),
(6,'KR006','Mojokerto',22000.00,'2026-02-06 13:00:00','2026-02-07 10:00:00','Selesai'),
(7,'KR007','Jombang',16000.00,'2026-02-07 13:00:00','2026-02-08 09:00:00','Diproses'),
(8,'KR008','Pasuruan',14000.00,'2026-02-08 13:00:00','2026-02-09 08:00:00','Diproses'),
(9,'KR009','Kediri',27000.00,'2026-02-09 13:00:00','2026-02-10 15:00:00','Selesai'),
(10,'KR010','Madiun',25000.00,'2026-02-10 13:00:00','2026-02-11 13:00:00','Dikirim'),
(11,'KR011','Blitar',23000.00,'2026-02-11 13:00:00','2026-02-12 11:00:00','Diproses'),
(12,'KR012','Tuban',26000.00,'2026-02-12 13:00:00','2026-02-13 16:00:00','Selesai'),
(13,'KR013','Bojonegoro',28000.00,'2026-02-13 13:00:00','2026-02-14 10:00:00','Diproses'),
(14,'KR014','Probolinggo',32000.00,'2026-02-14 13:00:00','2026-02-15 17:00:00','Dikirim'),
(15,'KR015','Banyuwangi',35000.00,'2026-02-15 13:00:00','2026-02-16 18:00:00','Selesai'),
(16,'KR016','Lumajang',24000.00,'2026-02-16 14:00:00',NULL,'Diproses'),
(17,'KR017','Situbondo',29000.00,'2026-02-17 14:00:00',NULL,'Dikirim'),
(18,'KR018','Bondowoso',28000.00,'2026-02-18 14:00:00','2026-02-19 15:00:00','Selesai'),
(19,'KR019','Pacitan',38000.00,'2026-02-19 14:00:00',NULL,'Diproses'),
(20,'KR020','Ponorogo',33000.00,'2026-02-20 14:00:00','2026-02-21 16:00:00','Selesai');


INSERT INTO retur_barang (id_detail, jumlah_retur, alasan, tanggal_retur, status_retur) VALUES
(1,1,'Barang rusak saat diterima','2026-02-05 09:00:00','Diproses'),
(4,1,'Ukuran tidak sesuai','2026-02-08 10:00:00','Selesai'),
(7,1,'Barang tidak sesuai pesanan','2026-02-11 11:00:00','Diproses'),
(10,1,'Kemasan rusak','2026-02-14 12:00:00','Menunggu'),
(13,1,'Produk cacat','2026-02-17 13:00:00','Selesai'),
(16,1,'Salah warna barang','2026-02-18 14:00:00','Ditolak'),
(19,1,'Alat tidak berfungsi','2026-02-19 10:00:00','Diproses'),
(22,1,'Barang kadaluarsa','2026-02-20 11:30:00','Selesai'),
(25,1,'Komponen kurang lengkap','2026-02-21 15:00:00','Menunggu'),
(26,1,'Cacat fisik pada casing','2026-02-22 09:00:00','Selesai');


-- QUERY SELECT: Single Table
-- Menampilkan 3 barang termahal untuk analisis pasar (Rentang & Limit)
SELECT nama_barang, harga 
FROM barang 
ORDER BY harga DESC 
LIMIT 3;

-- Mengelompokkan jenis barang berdasarkan bobot logistiknya (Ekspresi CASE)
SELECT nama_barang, berat_gram,
    CASE 
        WHEN berat_gram >= 5000 THEN 'Kargo/Berat'
        WHEN berat_gram >= 1000 THEN 'Sedang'
        ELSE 'Ringan (Reguler)'
    END AS kategori_bobot
FROM barang;


-- JOIN RELASIONAL: Multi-Tabel
-- Menampilkan nama pelanggan di setiap transaksi pesanan (INNER JOIN 2 Tabel)
SELECT p.id_pesanan, pl.nama_pelanggan, p.total_harga, p.status_pesanan
FROM pesanan p
JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan;

-- Menampilkan data manifes jalan kurir ke lokasi tujuan (LEFT JOIN 2 Tabel)
SELECT pg.id_pengiriman, k.nama_kurir, pg.alamat_tujuan, pg.status_pengiriman
FROM pengiriman pg
LEFT JOIN kurir k ON pg.id_kurir = k.id_kurir
WHERE pg.status_pengiriman <> 'Selesai';

-- FUNGSI AGREGASI, GROUP BY, & HAVING
-- Menghitung total uang masuk berdasarkan setiap metode pembayaran (Agregasi + GROUP BY)
SELECT metode_pembayaran, SUM(jumlah_bayar) AS total_uang_masuk
FROM pembayaran
GROUP BY metode_pembayaran;

-- Menampilkan metode pembayaran yang digunakan lebih dari 1 kali transaksi (Agregasi + HAVING)
SELECT metode_pembayaran, COUNT(id_pembayaran) AS frekuensi_penggunaan
FROM pembayaran
GROUP BY metode_pembayaran
HAVING COUNT(id_pembayaran) > 1;

-- SUBQUERY: Query di dalam Query
-- Menampilkan produk yang harganya di atas rata-rata harga seluruh produk (Subquery WHERE)
SELECT nama_barang, harga 
FROM barang 
WHERE harga > (SELECT AVG(harga) FROM barang);

-- Menampilkan daftar pesanan yang transaksinya sudah berstatus 'Lunas' (Subquery IN)
SELECT id_pesanan, id_pelanggan, total_harga
FROM pesanan
WHERE id_pesanan IN (
    SELECT id_pesanan 
    FROM pembayaran 
    WHERE status_pembayaran = 'Lunas'
);


-- VIEW: Tabel Virtual
-- Membuat VIEW untuk memantau stok barang di setiap gudang secara praktis
CREATE VIEW view_stok_gudang AS
SELECT b.nama_barang, g.nama_gudang, sg.jumlah_stok
FROM stok_gudang sg
JOIN barang b ON sg.id_barang = b.id_barang
JOIN gudang g ON sg.id_gudang = g.id_gudang;

-- Memanggil VIEW stok gudang untuk menampilkan data virtual
SELECT * FROM view_stok_gudang;
