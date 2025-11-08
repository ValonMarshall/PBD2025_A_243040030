--membuat database
CREATE DATABASE UNPAS;

USE UNPAS;

-- membuat table
CREATE TABLE Mahasiswa (
	nama VARCHAR(100),
	npm CHAR(9),
	alamat VARCHAR(100)
);

--mrngubah table
--menambahkan kolom semester
ALTER TABLE Mahasiswa
ADD semester CHAR(2);

--mengubah kolom alamat
ALTER TABLE Mahasiswa
ALTER COLUMN alamat VARCHAR(50);

--mengecek struktur tabel
EXEC sp_help 'Mahasiswa';

--membuat table dosen
CREATE TABLE Dosen(
	nama VARCHAR(100) NOT NULL,
	nip CHAR(9) UNIQUE,
	alamat VARCHAR(50),
	prodi VARCHAR(100)
);

 --menghapus kolom
 ALTER TABLE Dosen
 DROP COLUMN alamat;

 --mengecek struktur tabel Dosen
EXEC sp_help 'Dosen';

--nambahin constraint pada kolom
ALTER TABLE Mahasiswa
ADD CONSTRAINT UQ_npm_mahasiswa UNIQUE (npm);

--nambahon kolom nilai di tabel mahasiswa
ALTER TABLE Mahasiswa
ADD nilai INT;

--nambahin constraint default
AlTER TABLE Mahasiswa
ADD CONSTRAINT DF_nilai_mahasiswa DEFAULT 100 FOR nilai


--latihan 3
-------------------------------------------------------------
CREATE DATABASE Tokopedia;

USE Tokopedia;

--
CREATE TABLE PesananHeader (
	PesananID INT IDENTITY(1,1) PRIMARY KEY,

	TanggalPesanan DATETIME2 NOT NULL,

-- Ini adalah kolom foreign key
	PelangganID INT NOT NULL,

	StatusPesanan VARCHAR(10) NOT NULL,

-- Mendefinisikan constraint FOREIGN KEY (out-of-line)
	CONSTRAINT FK_Pesanan_Pelanggan
	FOREIGN KEY (PelangganID)
	REFERENCES Pelanggan(PelangganID),

-- Mendefinisikan constraint check
	CONSTRAINT CHK_StatusPesanan
	CHECK (StatusPesanan IN ('Baru', 'Proses', 'Selesai'))
);