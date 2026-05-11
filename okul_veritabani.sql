-- 1. "Okul" isminde veri tabanı oluşturuyoruz
CREATE DATABASE Okul;
GO

-- Oluşturduğumuz veri tabanını kullanıma alıyoruz
USE Okul;
GO

-- 2. "Ogrenciler" isminde tablo oluşturuyoruz
CREATE TABLE Ogrenciler (
    OgrenciID int PRIMARY KEY,
    Ad nvarchar(50),
    Soyad nvarchar(50),
    Bolum nvarchar(100)
);
GO

-- 3. INSERT: Tabloya yeni kayıt ekleme
INSERT INTO Ogrenciler (OgrenciID, Ad, Soyad, Bolum)
VALUES (1, 'Ömer Çetin', 'Yalman', 'Yazılım Mühendisliği');

INSERT INTO Ogrenciler (OgrenciID, Ad, Soyad, Bolum)
VALUES (2, 'Ahmet', 'Yılmaz', 'Bilgisayar Mühendisliği');
GO

-- 4. SELECT: Tablodaki öğrencileri listeleme
SELECT * FROM Ogrenciler;

-- 5. UPDATE: Var olan kaydı güncelleme
UPDATE Ogrenciler 
SET Bolum = 'Yapay Zeka Mühendisliği' 
WHERE OgrenciID = 2;

-- 6. DELETE: Kayıt silme
DELETE FROM Ogrenciler 
WHERE OgrenciID = 2;

-- Son durumu görmek için tekrar listeleme
SELECT * FROM Ogrenciler;