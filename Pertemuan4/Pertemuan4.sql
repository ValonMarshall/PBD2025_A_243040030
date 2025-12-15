USE KampusDB

--CROSS JOIN
--Menampilkan semua kombinasi Mahasiswa dan Mata Kuliah
SELECT NamaMahasiswa FROM Mahasiswa
SELECT NamaMK FROM MataKuliah

SELECT M.NamaMahasiswa, MK.NamaMK
FROM Mahasiswa AS M
CROSS JOIN MataKuliah AS MK;

--Menampilkan semua kombinasi Dosen dan Ruangan
SELECT NamaDosen FROM Dosen
SELECT KodeRuangan FROM Ruangan

SELECT D.NamaDosen, R.KodeRuangan
FROM Dosen D --bisa alias tanpa harus nulis AS
CROSS JOIN Ruangan R;

--LEFT JOIN
--Menampilkan semua mahasiswa termasuk yang belum mengambil KRS
SELECT NamaMahasiswa FROM Mahasiswa
SELECT MataKuliahID FROM MataKuliah

SELECT M.NamaMahasiswa, K.MataKuliahID
FROM Mahasiswa AS M
LEFT JOIN KRS AS K ON M.MahasiswaID = K.MahasiswaID;

--Menampilkan semua matakuliah, termasuk yang belum mempunyai jadwal
SELECT MK.NamaMK, J.Hari
FROM MataKuliah AS MK
LEFT JOIN JadwalKuliah AS J ON MK.MataKuliahID = J.MataKuliahID;

--RIGHT JOIN
--Menampilkan semua jadwal, walaupun tidak ada matakuliah
SELECT MK.NamaMK, J.Hari
FROM Matakuliah MK
RIGHT JOIN JadwalKuliah J ON MK.MataKuliahID = J.MataKuliahID;

--Menampilkan semua ruangan, apakah dipakai atau tidak
SELECT R.KodeRuangan, J.Hari
FROM JadwalKuliah AS J
RIGHT JOIN Ruangan AS R ON J.RuanganID = R.RuanganID;

--INNER JOIN
--Menampilkan gabungan tabel Mahasiswa + MataKuliah melalui tabel KRS
SELECT * FROM Mahasiswa
SELECT * FROM KRS
SELECT * FROM MataKuliah

SELECT M.NamaMahasiswa, MK.NamaMK
FROM KRS K
INNER JOIN Mahasiswa M ON K.MahasiswaID = M.MahasiswaID
INNER JOIN MataKuliah MK ON K.MataKuliahID = MK.MataKuliahID;

--Menampilkan matakuliah dan dosen pengampunya
SELECT MK.NamaMK, D.NamaDosen
FROM MataKuliah AS MK
JOIN Dosen AS D ON MK.DosenID = D.DosenID; --JOIN sama saja dengan INNER JOIN karena itu defaultnya

--Menampilkan Jadwal lengkap MK + Dosen + Ruangan
SELECT MK.NamaMK, D.NamaDosen, R.KodeRuangan, J.Hari
FROM JadwalKuliah AS J
INNER JOIN MataKuliah AS MK ON J.MataKuliahID = MK.MataKuliahID
INNER JOIN Dosen AS D ON J.DosenID = D.DosenID
INNER JOIN Ruangan AS R ON J.RuanganID = R.RuanganID;

--Menampilkan nama mahasiswa, nama matakuliah, dan nilai akhir
SELECT M.NamaMahasiswa, MK.NamaMK, N.NilaiAkhir
FROM Nilai AS N
INNER JOIN Mahasiswa AS M ON N.MahasiswaID = M.MahasiswaID
INNER JOIN MataKuliah AS MK ON N.MataKuliahID = MK.MataKuliahID;

--Menampilkan dosen dan matakuliah yang diajar
SELECT D.NamaDosen,MK.NamaMK
FROM Dosen D
JOIN MataKuliah AS MK ON D.DosenID = MK.DosenID;

--SELF JOIN
--Mencari pasangan mahasiswa dari prodi yang sama
SELECT  A.NamaMahasiswa AS Mahasiswa1,
		B.NamaMahasiswa AS Mahasiswa2,
		A.Prodi
FROM Mahasiswa AS A
INNER JOIN Mahasiswa B ON A.Prodi = B.Prodi
WHERE A.MahasiswaID < B.MahasiswaID; -- agar tidak ada pasangan yang sama
	