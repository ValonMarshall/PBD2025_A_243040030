--LATIHAN
--1.Tampilkan nama mahasiswa beserta prodi-nya dari tabel Mahasiswa,tetapi hanya mahasiswa yang memiliki nilai di tabel Nilai.
SELECT M.NamaMahasiswa, M.Prodi, N.NilaiAkhir
FROM Mahasiswa AS M
INNER JOIN Nilai AS N ON M.MahasiswaID = N.MahasiswaID

--2.Tampilkan nama dosen dan ruangan tempat dosen tersebut mengajar
SELECT D.NamaDosen, R.KodeRuangan
FROM Dosen AS D
INNER JOIN Ruangan AS R ON D.DosenID = R.DosenID 



--------------------------
SELECT NamaDosen FROM Dosen
SELECT KodeRuangan FROM Ruangan

SELECT D.NamaDosen, R.KodeRuangan
FROM Dosen D --bisa alias tanpa harus nulis AS
CROSS JOIN Ruangan R;

--3. Tampilkan daftar mahasiswa yang mengambil suatu mata kuliah beserta nama mata kuliah dan dosen pengampu-nya.
--4. Tampilkan jadwal kuliah berisi nama mata kuliah, nama dosen, dan hari kuliah, tetapi tidak perlu menampilkan ruangan.
--5. Tampilkan nilai mahasiswa lengkap dengan nama mahasiswa, nama mata kuliah, nama dosen pengampu, dan nilai akhirnya.