
-- Verificar y eliminar la DB si ya existe (para asegurar un inicio limpio)
IF DB_ID('SistemaVentas') IS NOT NULL
BEGIN
    DROP DATABASE SistemaVentas;
END
GO

-- 1. Crear la Base de Datos
CREATE DATABASE SistemaVentas;
GO

-- 2. Usar la nueva Base de Datos
USE SistemaVentas;
GO

-- 1. Tabla Clientes
CREATE TABLE Clientes (
    ClienteID INT IDENTITY(1,1) PRIMARY KEY, -- PK autoincremental
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Telefono VARCHAR(15)
);
GO

-- 2. Tabla Productos
CREATE TABLE Productos (
    ProductoID INT IDENTITY(100,1) PRIMARY KEY, -- PK, empezamos en 100 para diferenciar
    NombreProducto VARCHAR(100) NOT NULL,
    Precio DECIMAL(10, 2) NOT NULL CHECK (Precio > 0),
    Stock INT NOT NULL DEFAULT 0 CHECK (Stock >= 0)
);
GO

-- 3. Tabla Venta (Encabezado)
CREATE TABLE Venta (
    VentaID INT IDENTITY(1000,1) PRIMARY KEY, -- PK, empezamos en 1000
    ClienteID INT NOT NULL,
    FechaVenta DATE NOT NULL DEFAULT GETDATE(),
    TotalVenta DECIMAL(10, 2) NOT NULL,
    
    -- FK que relaciona Venta con Clientes
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID)
);
GO

-- 4. Tabla DetalleVenta (Líneas de la venta)
CREATE TABLE DetalleVenta (
    DetalleID INT IDENTITY(1,1) PRIMARY KEY, -- PK
    VentaID INT NOT NULL,
    ProductoID INT NOT NULL,
    Cantidad INT NOT NULL CHECK (Cantidad > 0),
    PrecioUnitario DECIMAL(10, 2) NOT NULL,
    Subtotal DECIMAL(10, 2) NOT NULL,
    
    -- FK que relaciona DetalleVenta con Venta
    FOREIGN KEY (VentaID) REFERENCES Venta(VentaID),
    
    -- FK que relaciona DetalleVenta con Productos
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);
GO

USE SistemaVentas;
GO

-- 1. Insertar Clientes
INSERT INTO Clientes (Nombre, Apellido, Email, Telefono) VALUES
('Ana', 'Gomez', 'ana.gomez@mail.com', '555-1234'),
('Luis', 'Perez', 'luis.perez@mail.com', '555-5678'),
('Maria', 'Lopez', 'maria.lopez@mail.com', '555-9012');
GO

-- 2. Insertar Productos
INSERT INTO Productos (NombreProducto, Precio, Stock) VALUES
('Laptop Pro X', 1200.00, 50),
('Mouse Ergonomico', 25.50, 200),
('Teclado Mecanico', 75.00, 150),
('Monitor Curvo 27"', 350.00, 80);
GO

-- 3. Insertar Ventas (Encabezados)
-- Venta 1: Cliente Ana (ClienteID 1)
INSERT INTO Venta (ClienteID, TotalVenta) VALUES (1, 1275.00); 

-- Venta 2: Cliente Luis (ClienteID 2)
INSERT INTO Venta (ClienteID, TotalVenta) VALUES (2, 850.00); 
GO

-- 4. Insertar Detalles de Venta
-- Detalles para Venta 1 (ID 1000)
INSERT INTO DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario, Subtotal) VALUES
(1000, 100, 1, 1200.00, 1200.00), -- Laptop
(1000, 101, 3, 25.00, 75.00);   -- Mouse

-- Detalles para Venta 2 (ID 1001)
INSERT INTO DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario, Subtotal) VALUES
(1001, 103, 2, 350.00, 700.00),  -- Monitor
(1001, 102, 2, 75.00, 150.00);   -- Teclado
GO

--Escenarios de Consulta para los Departamentos

---Esta es la sección más importante para el tutorial práctico, ya que demuestra la utilidad de SQL para obtener información de negocio. Presenta las preguntas y luego la solución en T-SQL.

--Escenario 1: Departamento de Ventas (Reporte de Ingresos)

--Pregunta de Negocio: ¿Cuánto se ha vendido en total y cuál es la venta de mayor valor?

--Total de Ingresos: Obtener la suma total de todas las ventas.  
SELECT SUM(TotalVenta) AS IngresoTotal FROM Venta;

--Mejor Venta: Encontrar el ID, fecha y monto de la venta más grande. 
SELECT TOP 1 VentaID, FechaVenta, TotalVenta FROM Venta ORDER BY TotalVenta DESC;

--Escenario 2: Departamento de Marketing (Identificación de Clientes VIP)

--Pregunta de Negocio: ¿Cuáles son los nombres de nuestros clientes y el total que ha gastado cada uno?

--Gasto por Cliente: Unir las tablas `Clientes` y `Venta` y agrupar por cliente para ver su gasto total acumulado. 

SELECT C.Nombre, C.Apellido, SUM(V.TotalVenta) AS GastoTotal
FROM Clientes C JOIN Venta V ON C.ClienteID = V.ClienteID
GROUP BY C.Nombre, C.Apellido ORDER BY GastoTotal DESC;

--Escenario 3: Departamento de Inventario (Productos Vendidos y Stock)

--Pregunta de Negocio: ¿Qué productos se han vendido más en términos de unidades y cuál es su stock actual?

--Top Productos Vendidos: Usar `DetalleVenta` y `Productos` para sumar las cantidades vendidas de cada producto. 

SELECT P.NombreProducto, SUM(DV.Cantidad) AS UnidadesVendidas, P.Stock
FROM DetalleVenta DV JOIN Productos P ON DV.ProductoID = P.ProductoID
GROUP BY P.NombreProducto, P.Stock
ORDER BY UnidadesVendidas DESC;

--Escenario 4: Gerencia General (Detalle de una Transacción Específica)

--Pregunta de Negocio: Necesitamos el detalle completo de la **Venta ID 1000 (cliente, productos, cantidades y subtotales).

--Detalle de Venta: Unir `Clientes`, `Venta`, `DetalleVenta` y `Productos` para obtener todos los datos relacionados.  

SELECT C.Nombre AS Cliente, V.FechaVenta, P.NombreProducto, DV.Cantidad, DV.PrecioUnitario, DV.Subtotal 
FROM Venta V 
JOIN Clientes C ON V.ClienteID = C.ClienteID
JOIN DetalleVenta DV ON V.VentaID = DV.VentaID
JOIN Productos P ON DV.ProductoID = P.ProductoID
WHERE V.VentaID = 1000; 

