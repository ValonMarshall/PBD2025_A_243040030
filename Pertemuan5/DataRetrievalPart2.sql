USE KampusDB;

--SUBQUERY
---Menampilkan dosen yang mengajar di matakuliah Basis Data
SELECT NamaDosen
FROM Dosen
WHERE DosenID = (
	SELECT DosenID
	FROM MataKuliah
	WHERE NamaMK = 'Basis Data'
);

---Menampilkan mahasiswa yang memiliki nilai A
SELECT NamaMahasiswa
FROM Mahasiswa
WHERE MahasiswaID IN ( --jika memakai = , akan error
	SELECT MahasiswaID
	FROM Nilai
	WHERE NilaiAkhir = 'A'
);

--Menampilkan daftar prodi yang mahasiswanya >2
SELECT Prodi, TotalMhs
FROM (
	SELECT Prodi, COUNT(*) AS TotalMhs
	FROM Mahasiswa
	GROUP BY Prodi
) AS HitungMhs
WHERE TotalMhs > 2;

---Menampilkan mata kuliah yang diajar oleh dosen dari prodi Informatika
SELECT NamaMK
FROM MataKuliah
WHERE DosenID IN (
	SELECT DosenID
	FROM Dosen
	WHERE Prodi = 'Informatika'
);

--CTE
---CTE untuk daftar mahasiswa informatika
WITH MhsIF AS (
	SELECT *
	FROM Mahasiswa
	WHERE Prodi = 'Informatika'
)
SELECT NamaMahasiswa, Angkatan
FROM MhsIF;

---CTE untuk menghitung jumlah mahasiswa per prodi
WITH JumlahPerProdi AS (
	SELECT Prodi, COUNT(*) AS TotalMahasiswa
	FROM mahasiswa
	GROUP BY Prodi
)
SELECT *
FROM JumlahPerProdi;


--SET OPERATOR
---UNION: Menggabungkan daftar nama dosen dan nama mahasiswa tanpa duplikat
SELECT NamaDosen AS Nama
FROM Dosen
	UNION
SELECT NamaMahasiswa
FROM Mahasiswa;

---UNION ALL: Menggabungkan ruangan yang kapasitasnya >40 dan <40, termasuk duplikast
SELECT KodeRuangan, Kapasitas
FROM Ruangan
WHERE Kapasitas > 40
	UNION ALL
SELECT KodeRuangan, Kapasitas
FROM Ruangan
WHERE Kapasitas < 40;

---INTERSECT: Mahasiswa yang ada di table KRS dan tabel Nilai
SELECT MahasiswaID
FROM KRS
SELECT MahasiswaID
FROM Nilai;

SELECT MahasiswaID
FROM KRS
	INTERSECT
SELECT MahasiswaID
FROM Nilai;

---EXCEPT: menampilkan mahasiswa yang terdapat di tabel pertama tapi tidak ada di tabel kedua
SELECT MahasiswaID
FROM KRS
SELECT MahasiswaID
FROM Nilai;

SELECT MahasiswaID
FROM KRS
	EXCEPT
SELECT MahasiswaID
FROM Nilai;

---ROLLUP: Rollup jumlah mahasiswa per prodi dan total keseluruhan
SELECT Prodi, COUNT(*) AS TotalMahasiswa
FROM Mahasiswa
GROUP BY (Prodi);

SELECT Prodi, COUNT(*) AS TotalMahasiswa
FROM Mahasiswa
GROUP BY ROLLUP (Prodi);

---CUBE: Jumlah Mahasiswa berdasarkan prodi dan angkatan
SELECT Prodi, Angkatan, COUNT(*) AS TotalMahasiswa
FROM Mahasiswa
GROUP BY CUBE (Prodi, Angkatan);


--GROUPING SETS
---Total mahasiswa berdasarkan prodi, angkatan, dan total keseluruhan
SELECT Prodi, Angkatan, COUNT(*) AS TotalMahasiswa
FROM Mahasiswa
GROUP BY GROUPING SETS (
	(Prodi), --subtotal per prodi
	(Angkatan), --subtotal per angkatan
	() --grand total/total mahasiswa
);


--WINDOW FUNCTION
---Menampilkan nama mahasiswa + total mahasiswa di prodi yang sama
SELECT 
	NamaMahasiswa,
	Prodi,
	COUNT(*) 
FROM Mahasiswa
GROUP BY NamaMahasiswa, Prodi;

SELECT 
	NamaMahasiswa,
	Prodi,
	COUNT(*) OVER (PARTITION BY Prodi) AS TotalMahasiswaPerProdi
FROM Mahasiswa;

