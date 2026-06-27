CREATE DATABASE DW_AdventureWorks;
GO

USE DW_AdventureWorks;
GO

CREATE TABLE DimProducto
(
    ProductoKey INT PRIMARY KEY,
    NombreProducto NVARCHAR(100),
    NumeroProducto NVARCHAR(50),
    Color NVARCHAR(30),
    Tamaño NVARCHAR(20),
    Peso DECIMAL(10,2),
    Categoria NVARCHAR(100),
    Subcategoria NVARCHAR(100),
    Modelo NVARCHAR(100),
    PrecioLista MONEY
);

CREATE TABLE DimCliente
(
    ClienteKey INT PRIMARY KEY,
    Nombre NVARCHAR(50),
    Apellido NVARCHAR(50),
    TipoCliente NVARCHAR(50),
    Ciudad NVARCHAR(50),
    Estado NVARCHAR(50),
    Pais NVARCHAR(50)
);

CREATE TABLE DimFecha
(
    FechaKey INT PRIMARY KEY,
    Fecha DATE,
    Dia INT,
    Mes INT,
    NombreMes NVARCHAR(30),
    Trimestre INT,
    Año INT,
    DiaSemana NVARCHAR(30)
);

CREATE TABLE DimTerritorio
(
    TerritorioKey INT PRIMARY KEY,
    NombreTerritorio NVARCHAR(50),
    Pais NVARCHAR(50),
    GrupoTerritorio NVARCHAR(50)
);

CREATE TABLE DimVendedor
(
    VendedorKey INT PRIMARY KEY,
    Nombre NVARCHAR(50),
    Apellido NVARCHAR(50),
    Cargo NVARCHAR(100),
    Territorio NVARCHAR(50)
);

CREATE TABLE FactVentas
(
    VentaKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductoKey INT,
    ClienteKey INT,
    FechaKey INT,
    TerritorioKey INT,
    VendedorKey INT,
    Cantidad INT,
    PrecioUnitario MONEY,
    Descuento MONEY,
    TotalVenta MONEY,

    CONSTRAINT FK_Fact_Producto FOREIGN KEY (ProductoKey) REFERENCES DimProducto(ProductoKey),
    CONSTRAINT FK_Fact_Cliente FOREIGN KEY (ClienteKey) REFERENCES DimCliente(ClienteKey),
    CONSTRAINT FK_Fact_Fecha FOREIGN KEY (FechaKey) REFERENCES DimFecha(FechaKey),
    CONSTRAINT FK_Fact_Territorio FOREIGN KEY (TerritorioKey) REFERENCES DimTerritorio(TerritorioKey),
    CONSTRAINT FK_Fact_Vendedor FOREIGN KEY (VendedorKey) REFERENCES DimVendedor(VendedorKey)
);

