
-- 1. Crear Base de Datos


if not exists (select * from sys.databases where name = 'TechZoneDB')
create database TechZoneDB
go

use TechZoneDB
go


-- 2. Eliminación de tablas


if object_id('DetalleVentas') is not null drop table DetalleVentas;
if object_id('Ventas') is not null drop table Ventas;
if object_id('Productos') is not null drop table Productos;
if object_id('Clientes') is not null drop table Clientes;
go


-- 3. Creación de tablas con sus restricciones


create table Clientes (
    IdCliente int constraint PK_Clientes primary key,
    Nombre varchar(50) check (Nombre not like '') not null,
    Apellido varchar(50) check (Apellido not like '') not null,
    Email varchar(100) constraint UQ_Clientes_Email unique check (Email not like '') not null,
    Telefono varchar(20) check (Telefono not like ''),
    FechaRegistro date default getdate() 
)

create table Productos (
    IdProducto int constraint PK_Productos primary key,
    Nombre varchar(100) check (Nombre not like '') not null,
    Precio decimal(10,2) check (Precio > 0) not null,
    Stock int check (Stock >= 0) not null
)

create table Ventas (
    IdVenta int constraint PK_Ventas primary key,
    IdCliente int constraint FK_Ventas_Clientes foreign key references Clientes(IdCliente) not null,
    FechaVenta date default getdate(),
    Total decimal(10,2) default 0.00 check (Total >= 0)
)

create table DetalleVentas (
    IdDetalle int constraint PK_DetalleVentas primary key,
    IdVenta int constraint FK_DetalleVentas_Ventas foreign key references Ventas(IdVenta) not null,
    IdProducto int constraint FK_DetalleVentas_Productos foreign key references Productos(IdProducto) not null,
    Cantidad int check (Cantidad > 0) not null,
    PrecioUnitario decimal(10,2) check (PrecioUnitario > 0) not null,
    Subtotal decimal(10,2) check (Subtotal >= 0) not null
)
go


-- 4. Inserción de Datos


-- insertar 10 clientes
insert into Clientes (IdCliente, Nombre, Apellido, Email, Telefono) values
(1, 'Juan', 'Perez', 'juan.perez@email.com', '555-0101'),
(2, 'Maria', 'Gomez', 'maria.gomez@email.com', '555-0102'),
(3, 'Carlos', 'Lopez', 'carlos.lopez@email.com', '555-0103'),
(4, 'Ana', 'Martinez', 'ana.martinez@email.com', '555-0104'),
(5, 'Luis', 'Rodriguez', 'luis.rodriguez@email.com', '555-0105'),
(6, 'Elena', 'Fernandez', 'elena.fernandez@email.com', '555-0106'),
(7, 'Pedro', 'Garcia', 'pedro.garcia@email.com', '555-0107'),
(8, 'Laura', 'Sanchez', 'laura.sanchez@email.com', '555-0108'),
(9, 'Miguel', 'Romero', 'miguel.romero@email.com', '555-0109'),
(10, 'Sofia', 'Torres', 'sofia.torres@email.com', '555-0110')

-- insertar 10 productos
insert into Productos (IdProducto, Nombre, Precio, Stock) values
(1, 'Laptop Dell XPS', 1200.00, 15),
(2, 'Mouse Inalambrico Logitech', 25.50, 50),
(3, 'Teclado Mecanico Razer', 110.00, 20),
(4, 'Monitor Samsung 27"', 250.00, 10),
(5, 'Auriculares HyperX', 80.00, 30),
(6, 'Disco Duro Externo 1TB', 60.00, 40),
(7, 'Memoria RAM 16GB', 75.00, 25),
(8, 'Tarjeta Grafica RTX 3060', 400.00, 4), 
(9, 'Impresora HP', 150.00, 8),
(10, 'Cable HDMI 2m', 10.00, 100)

-- insertar 10 ventas 
insert into Ventas (IdVenta, IdCliente, FechaVenta, Total) values
(1, 1, '2026-05-01', 1350.00),
(2, 2, '2026-05-02', 270.50),
(3, 3, '2026-05-03', 475.50),
(4, 4, '2026-05-04', 246.00),
(5, 5, '2026-05-05', 565.50),
(6, 6, '2026-05-06', 280.50),
(7, 7, '2026-05-07', 315.50),
(8, 8, '2026-04-15', 250.50),
(9, 9, '2026-04-20', 1405.50),
(10, 10, '2026-05-07', 190.50)

-- insertar 50 detalles de ventas 
insert into DetalleVentas (IdDetalle, IdVenta, IdProducto, Cantidad, PrecioUnitario, Subtotal) values
-- venta 1
(1, 1, 1, 1, 1200.00, 1200.00), (2, 1, 2, 2, 25.50, 51.00), (3, 1, 10, 1, 10.00, 10.00), (4, 1, 5, 1, 80.00, 80.00), (5, 1, 9, 1, 150.00, 150.00),
-- venta 2
(6, 2, 3, 1, 110.00, 110.00), (7, 2, 2, 1, 25.50, 25.50), (8, 2, 10, 2, 10.00, 20.00), (9, 2, 7, 1, 75.00, 75.00), (10, 2, 6, 1, 60.00, 60.00),
-- venta 3
(11, 3, 4, 1, 250.00, 250.00), (12, 3, 5, 1, 80.00, 80.00), (13, 3, 10, 1, 10.00, 10.00), (14, 3, 2, 1, 25.50, 25.50), (15, 3, 3, 1, 110.00, 110.00),
-- venta 4
(16, 4, 5, 1, 80.00, 80.00), (17, 4, 10, 3, 10.00, 30.00), (18, 4, 2, 2, 25.50, 51.00), (19, 4, 6, 1, 60.00, 60.00), (20, 4, 9, 1, 150.00, 150.00),
-- venta 5
(21, 5, 8, 1, 400.00, 400.00), (22, 5, 6, 1, 60.00, 60.00), (23, 5, 2, 1, 25.50, 25.50), (24, 5, 10, 1, 10.00, 10.00), (25, 5, 7, 1, 75.00, 75.00),
-- venta 6
(26, 6, 7, 1, 75.00, 75.00), (27, 6, 2, 1, 25.50, 25.50), (28, 6, 10, 1, 10.00, 10.00), (29, 6, 6, 1, 60.00, 60.00), (30, 6, 3, 1, 110.00, 110.00),
-- venta 7
(31, 7, 9, 1, 150.00, 150.00), (32, 7, 10, 2, 10.00, 20.00), (33, 7, 2, 1, 25.50, 25.50), (34, 7, 6, 1, 60.00, 60.00), (35, 7, 5, 1, 80.00, 80.00),
-- venta 8
(36, 8, 2, 1, 25.50, 25.50), (37, 8, 10, 1, 10.00, 10.00), (38, 8, 6, 1, 60.00, 60.00), (39, 8, 7, 1, 75.00, 75.00), (40, 8, 5, 1, 80.00, 80.00),
-- venta 9
(41, 9, 1, 1, 1200.00, 1200.00), (42, 9, 2, 1, 25.50, 25.50), (43, 9, 10, 1, 10.00, 10.00), (44, 9, 6, 1, 60.00, 60.00), (45, 9, 3, 1, 110.00, 110.00),
-- venta 10
(46, 10, 10, 2, 10.00, 20.00), (47, 10, 2, 1, 25.50, 25.50), (48, 10, 6, 1, 60.00, 60.00), (49, 10, 7, 1, 75.00, 75.00), (50, 10, 10, 1, 10.00, 10.00)
go



-- 5. Consultas solicitadas


-- 1. mostrar todos los clientes registrados.
select 
    
    Nombre as 'Nombre',
    Apellido as 'Apellido',
    Email as 'Correo Electrónico',
    Telefono as 'Teléfono de Contacto',
    FechaRegistro as 'Fecha de Registro'
from Clientes;

-- 2. mostrar productos con stock menor a 5.
select 
    Nombre as 'Producto Agotándose',
    Precio as 'Precio Unitario',
    Stock as 'Existencias Actuales'
from Productos 
where Stock < 5;

-- 3. mostrar ventas realizadas por cada cliente.
select 
    c.Nombre + ' ' + c.Apellido as 'Cliente',
    v.IdVenta as 'Número de Factura',
    v.FechaVenta as 'Fecha de Compra',
    v.Total as 'Monto Total'
from Clientes c
join Ventas v on c.IdCliente = v.IdCliente

-- 4. mostrar el total vendido por cliente.
select 
    c.Nombre + ' ' + c.Apellido as 'Nombre del Cliente',
    count(v.IdVenta) as 'Cantidad de Compras',
    sum(v.Total) as 'Total Acumulado'
from Clientes c
join Ventas v on c.IdCliente = v.IdCliente
group by c.IdCliente, c.Nombre, c.Apellido

-- 5. mostrar el producto mas vendido (por cantidad).
select top 1 
    p.Nombre as 'Producto Líder en Ventas',
    sum(dv.Cantidad) as 'Unidades Totales Vendidas'
from Productos p
join DetalleVentas dv on p.IdProducto = dv.IdProducto
group by p.IdProducto, p.Nombre
order by [Unidades Totales Vendidas] desc

-- 6. mostrar ventas con mas de un producto.
select 
    IdVenta as 'ID de Venta',
    count(IdProducto) as 'Variedad de Productos'
from DetalleVentas
group by IdVenta
having count(IdProducto) > 1

-- 7. mostrar el promedio de ventas realizadas.
select 
    avg(Total) as 'Ticket Promedio de Venta' 
from Ventas

-- 8. mostrar productos que nunca se han vendido.
select 
    p.Nombre as 'Productos sin Movimiento',
    p.Stock as 'Stock Estancado'
from Productos p
left join DetalleVentas dv on p.IdProducto = dv.IdProducto
where dv.IdProducto is null

-- 9. mostrar el total general de ventas.
select 
    sum(Total) as 'Ingresos Totales Generales' 
from Ventas

-- 10. mostrar las ventas realizadas en el mes actual.
select 
    IdVenta as 'Venta del Mes',
    FechaVenta as 'Fecha de Transacción',
    Total as 'Importe'
from Ventas 
where month(FechaVenta) = month(getdate()) 
and year(FechaVenta) = year(getdate());

