/*
  Schema: KursSQL (Microsoft SQL Server / T‑SQL)
*/
IF DB_ID(N'KursSQL') IS NULL
BEGIN
  CREATE DATABASE KursSQL;
END
GO

USE KursSQL;
GO

IF SCHEMA_ID(N'dbo') IS NULL EXEC('CREATE SCHEMA dbo');
GO

IF OBJECT_ID(N'dbo.PozycjaZamowienia', N'U') IS NOT NULL DROP TABLE dbo.PozycjaZamowienia;
IF OBJECT_ID(N'dbo.Zamowienie', N'U') IS NOT NULL DROP TABLE dbo.Zamowienie;
IF OBJECT_ID(N'dbo.Produkt', N'U') IS NOT NULL DROP TABLE dbo.Produkt;
IF OBJECT_ID(N'dbo.Kategoria', N'U') IS NOT NULL DROP TABLE dbo.Kategoria;
IF OBJECT_ID(N'dbo.Klient', N'U') IS NOT NULL DROP TABLE dbo.Klient;
GO

CREATE TABLE dbo.Klient (
  KlientId       INT IDENTITY(1,1) PRIMARY KEY,
  Imie           NVARCHAR(50)  NOT NULL,
  Nazwisko       NVARCHAR(50)  NOT NULL,
  Email          NVARCHAR(255) NOT NULL UNIQUE,
  Telefon        NVARCHAR(30)  NULL,
  Miasto         NVARCHAR(100) NULL,
  DataRejestracji DATE         NOT NULL DEFAULT CAST(GETDATE() AS date)
);
GO

CREATE TABLE dbo.Kategoria (
  KategoriaId INT IDENTITY(1,1) PRIMARY KEY,
  Nazwa       NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE dbo.Produkt (
  ProduktId   INT IDENTITY(1,1) PRIMARY KEY,
  Nazwa       NVARCHAR(200) NOT NULL,
  KategoriaId INT           NOT NULL REFERENCES dbo.Kategoria(KategoriaId),
  CenaNetto   DECIMAL(12,2) NOT NULL CHECK (CenaNetto >= 0)
);
GO

CREATE TABLE dbo.Zamowienie (
  ZamowienieId   INT IDENTITY(1,1) PRIMARY KEY,
  KlientId       INT           NOT NULL REFERENCES dbo.Klient(KlientId),
  DataZamowienia DATE          NOT NULL,
  MiastoDostawy  NVARCHAR(100) NULL
);
GO

CREATE TABLE dbo.PozycjaZamowienia (
  PozycjaId     INT IDENTITY(1,1) PRIMARY KEY,
  ZamowienieId  INT           NOT NULL REFERENCES dbo.Zamowienie(ZamowienieId),
  ProduktId     INT           NOT NULL REFERENCES dbo.Produkt(ProduktId),
  Ilosc         INT           NOT NULL CHECK (Ilosc > 0),
  CenaNetto     DECIMAL(12,2) NOT NULL CHECK (CenaNetto >= 0)
);
GO

CREATE INDEX IX_Produkt_Kategoria ON dbo.Produkt(KategoriaId);
CREATE INDEX IX_Pozycja_Zamowienie ON dbo.PozycjaZamowienia(ZamowienieId);
CREATE INDEX IX_Pozycja_Produkt ON dbo.PozycjaZamowienia(ProduktId);
GO

