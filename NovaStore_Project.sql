/* =========================================================
   NOVASTORE E-TİCARET VERİ YÖNETİM SİSTEMİ
   SQL SERVER PROJESİ
   ========================================================= */


/* =========================================================
   BÖLÜM 1 - VERİ TABANI OLUŞTURMA
   ========================================================= */

USE master;
GO

IF DB_ID('NovaStoreDB') IS NOT NULL
BEGIN
    ALTER DATABASE NovaStoreDB
    SET SINGLE_USER
    WITH ROLLBACK IMMEDIATE;

    DROP DATABASE NovaStoreDB;
END
GO

CREATE DATABASE NovaStoreDB;
GO

USE NovaStoreDB;
GO


/* =========================================================
   BÖLÜM 1 - TABLOLARIN OLUŞTURULMASI
   ========================================================= */


/* -------------------------
   A. Categories
   ------------------------- */

CREATE TABLE Categories
(
    CategoryID INT IDENTITY(1,1) NOT NULL,
    CategoryName VARCHAR(50) NOT NULL,

    CONSTRAINT PK_Categories
        PRIMARY KEY (CategoryID)
);
GO


/* -------------------------
   B. Products
   ------------------------- */

CREATE TABLE Products
(
    ProductID INT IDENTITY(1,1) NOT NULL,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
        CONSTRAINT DF_Products_Stock DEFAULT 0,
    CategoryID INT NOT NULL,

    CONSTRAINT PK_Products
        PRIMARY KEY (ProductID),

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID)
);
GO


/* -------------------------
   C. Customers
   ------------------------- */

CREATE TABLE Customers
(
    CustomerID INT IDENTITY(1,1) NOT NULL,
    FullName VARCHAR(50) NOT NULL,
    City VARCHAR(20) NOT NULL,
    Email VARCHAR(100) NOT NULL,

    CONSTRAINT PK_Customers
        PRIMARY KEY (CustomerID),

    CONSTRAINT UQ_Customers_Email
        UNIQUE (Email)
);
GO


/* -------------------------
   D. Orders
   ------------------------- */

CREATE TABLE Orders
(
    OrderID INT IDENTITY(1,1) NOT NULL,
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL
        CONSTRAINT DF_Orders_OrderDate DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_Orders
        PRIMARY KEY (OrderID),

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);
GO


/* -------------------------
   E. OrderDetails
   ------------------------- */

CREATE TABLE OrderDetails
(
    DetailID INT IDENTITY(1,1) NOT NULL,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,

    CONSTRAINT PK_OrderDetails
        PRIMARY KEY (DetailID),

    CONSTRAINT FK_OrderDetails_Orders
        FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),

    CONSTRAINT FK_OrderDetails_Products
        FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);
GO


/* =========================================================
   BÖLÜM 2 - VERİ GİRİŞİ
   ========================================================= */


/* =========================================================
   GÖREV 1 - 5 KATEGORİ
   ========================================================= */

INSERT INTO Categories (CategoryName)
VALUES
('Elektronik'),
('Giyim'),
('Kitap'),
('Kozmetik'),
('Ev ve Yasam');
GO


/* =========================================================
   GÖREV 2 - 12 ÜRÜN
   ========================================================= */

INSERT INTO Products
(
    ProductName,
    Price,
    Stock,
    CategoryID
)
VALUES
('Kablosuz Kulaklik', 899.90, 15, 1),
('Bluetooth Hoparlor', 1299.90, 25, 1),
('Akilli Saat', 2499.90, 8, 1),

('Basic T-Shirt', 349.90, 30, 2),
('Kot Pantolon', 899.90, 12, 2),
('Kadin Sweatshirt', 649.90, 18, 2),

('Suc ve Ceza', 249.90, 40, 3),
('Simyaci', 199.90, 17, 3),

('Nemlendirici Krem', 449.90, 10, 4),
('Maskara', 299.90, 22, 4),

('Kahve Makinesi', 3299.90, 6, 5),
('Masa Lambasi', 599.90, 14, 5);
GO


/* =========================================================
   GÖREV 3 - 6 MÜŞTERİ
   ========================================================= */

INSERT INTO Customers
(
    FullName,
    City,
    Email
)
VALUES
('Ahmet Yilmaz', 'Istanbul', 'ahmet.yilmaz@email.com'),
('Ayse Demir', 'Ankara', 'ayse.demir@email.com'),
('Mehmet Kaya', 'Izmir', 'mehmet.kaya@email.com'),
('Elif Sari', 'Bursa', 'elif.sari@email.com'),
('Can Aydin', 'Antalya', 'can.aydin@email.com'),
('Zeynep Celik', 'Istanbul', 'zeynep.celik@email.com');
GO


/* =========================================================
   GÖREV 4 - 10 SİPARİŞ
   ========================================================= */

INSERT INTO Orders
(
    CustomerID,
    OrderDate,
    TotalAmount
)
VALUES
(1, DATEADD(DAY, -1, GETDATE()), 2199.80),
(2, DATEADD(DAY, -3, GETDATE()), 899.90),
(3, DATEADD(DAY, -5, GETDATE()), 1299.90),
(4, DATEADD(DAY, -7, GETDATE()), 499.80),
(5, DATEADD(DAY, -10, GETDATE()), 3299.90),
(6, DATEADD(DAY, -12, GETDATE()), 649.90),
(1, DATEADD(DAY, -15, GETDATE()), 2849.80),
(2, DATEADD(DAY, -20, GETDATE()), 499.80),
(3, DATEADD(DAY, -25, GETDATE()), 349.90),
(4, DATEADD(DAY, -30, GETDATE()), 1199.70);
GO


/* =========================================================
   GÖREV 4 - SİPARİŞ DETAYLARI
   ========================================================= */

INSERT INTO OrderDetails
(
    OrderID,
    ProductID,
    Quantity
)
VALUES
(1, 1, 1),
(1, 2, 1),

(2, 5, 1),

(3, 2, 1),

(4, 8, 1),
(4, 10, 1),

(5, 11, 1),

(6, 6, 1),

(7, 3, 1),
(7, 4, 1),

(8, 7, 2),

(9, 4, 1),

(10, 9, 2),
(10, 10, 1);
GO


/* =========================================================
   BÖLÜM 3 - SORGULAMA VE ANALİZ
   ========================================================= */


/* =========================================================
   GÖREV 4 - TEMEL LİSTELEME
   Stok miktarı 20'den az olan ürünler
   stok miktarına göre AZALAN sırada
   ========================================================= */

SELECT
    ProductName AS UrunAdi,
    Stock AS StokMiktari
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;
GO


/* =========================================================
   GÖREV 5 - INNER JOIN
   Müşteri, şehir, sipariş tarihi ve toplam tutar
   ========================================================= */

SELECT
    C.FullName AS MusteriAdi,
    C.City AS Sehir,
    O.OrderDate AS SiparisTarihi,
    O.TotalAmount AS ToplamTutar
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
ORDER BY O.OrderDate DESC;
GO


/* =========================================================
   GÖREV 6 - ÇOKLU JOIN
   Ahmet Yilmaz'ın aldığı ürünler
   ========================================================= */

SELECT
    C.FullName AS MusteriAdi,
    P.ProductName AS UrunAdi,
    P.Price AS Fiyat,
    CA.CategoryName AS Kategori
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
INNER JOIN OrderDetails AS OD
    ON O.OrderID = OD.OrderID
INNER JOIN Products AS P
    ON OD.ProductID = P.ProductID
INNER JOIN Categories AS CA
    ON P.CategoryID = CA.CategoryID
WHERE C.FullName = 'Ahmet Yilmaz';
GO


/* =========================================================
   GÖREV 7 - GROUP BY + COUNT + LEFT JOIN
   Her kategoride kaç ürün var?
   ========================================================= */

SELECT
    CA.CategoryName AS Kategori,
    COUNT(P.ProductID) AS UrunSayisi
FROM Categories AS CA
LEFT JOIN Products AS P
    ON CA.CategoryID = P.CategoryID
GROUP BY CA.CategoryName
ORDER BY COUNT(P.ProductID) DESC;
GO


/* =========================================================
   GÖREV 8 - CİRO ANALİZİ
   Her müşterinin toplam cirosu
   En yüksekten en düşüğe
   ========================================================= */

SELECT
    C.FullName AS MusteriAdi,
    SUM(O.TotalAmount) AS ToplamCiro
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
GROUP BY C.FullName
ORDER BY SUM(O.TotalAmount) DESC;
GO


/* =========================================================
   GÖREV 9 - ZAMAN ANALİZİ
   Siparişlerin üzerinden kaç gün geçti?
   ========================================================= */

SELECT
    O.OrderID,
    O.OrderDate,
    DATEDIFF(DAY, O.OrderDate, GETDATE())
        AS GecenGunSayisi
FROM Orders AS O
ORDER BY DATEDIFF(DAY, O.OrderDate, GETDATE()) DESC;
GO


/* =========================================================
   BÖLÜM 4 - VIEW
   ========================================================= */


/* =========================================================
   GÖREV 10 - vw_SiparisOzet
   ========================================================= */

CREATE VIEW vw_SiparisOzet
AS
SELECT
    C.FullName AS MusteriAdi,
    O.OrderDate AS SiparisTarihi,
    P.ProductName AS UrunAdi,
    OD.Quantity AS Adet
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
INNER JOIN OrderDetails AS OD
    ON O.OrderID = OD.OrderID
INNER JOIN Products AS P
    ON OD.ProductID = P.ProductID;
GO


/* VIEW KONTROLÜ */

SELECT *
FROM vw_SiparisOzet;
GO


/* =========================================================
   GÖREV 11 - BACKUP
   =========================================================

   Windows SQL Server için yönergede istenen komut:

   BACKUP DATABASE NovaStoreDB
   TO DISK = 'C:\Yedek\NovaStoreDB.bak'
   WITH FORMAT,
   NAME = 'NovaStoreDB Full Backup';
   GO

   NOT:
   Sen Mac + Docker kullandığın için C:\Yedek\ yolu
   senin bilgisayarında bulunmuyor.
   Bu nedenle gerçek backup işlemini Docker ortamında
   ayrıca gerçekleştireceğiz.
*/


/* =========================================================
   PROJE SONU KONTROL
   ========================================================= */

SELECT * FROM Categories;
GO

SELECT * FROM Products;
GO

SELECT * FROM Customers;
GO

SELECT * FROM Orders;
GO

SELECT * FROM OrderDetails;
GO

SELECT * FROM vw_SiparisOzet;
GO