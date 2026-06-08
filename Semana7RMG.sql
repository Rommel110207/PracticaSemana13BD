--Crear BD
if  exists (select * from sys.databases where name = 'VentasDB')

drop database VentasDB


begin
	create database VentasDB
end
go
use VentasDB	


-- =========================================
if object_id('DetallePedidos', 'U') is not null drop table DetallePedidos;
if object_id('Pedidos', 'U') is not null drop table Pedidos;
if object_id('Productos', 'U') is not null drop table Productos;
if object_id('Clientes', 'U') is not null drop table Clientes;


create table Clientes
(
    idCliente int constraint PK_Clientes primary key identity(1,1), 
    nombre varchar(50) check (nombre not like ''), 
    apellido varchar(50) check (apellido not like ''), 
    email varchar(100) check (email not like ''), 
    telefono varchar(20) check (telefono not like '')
);

create table Productos
(
    idProducto int constraint PK_Productos primary key identity (1,1), 
    nombre varchar(50) check (nombre not like ''), 
    precio decimal(10,2) check (precio > 0)
);

create table Pedidos
(
    IdPedido int constraint PK_Pedidos primary key identity(1,1),
    IDcliente int constraint FK_Pedidos_Clientes foreign key references Clientes (IdCliente), 
    fecha date 
);

create table DetallePedidos
(
    IdDetalle int constraint PK_DetallePedidos primary key identity(1,1), 
    IdPedido int constraint FK_DetallePedidos_Pedidos foreign key references Pedidos(IdPedido), 
    IdProducto int constraint FK_DetallePedidos_Productos foreign key references Productos(idProducto), 
    cantidad int check (cantidad > 0)
);


insert into Clientes (nombre, apellido, email, telefono) values ('Juan', 'Perez','juan@email.com','8888-9999');
insert into Clientes (nombre, apellido, email, telefono) values ('Maria', 'Gomez','mg@email.com','7777-8888');

insert into Productos (nombre, precio) values ('Laptop', 1200.00);
insert into Productos (nombre, precio) values ('Smartphone', 800.00);

insert into Pedidos (IDcliente, fecha) values (1, '2024-06-01');
insert into Pedidos (IDcliente, fecha) values (2, '2024-06-02');

insert into DetallePedidos (IdPedido, IdProducto, cantidad) values (1, 1, 2);
insert into DetallePedidos (IdPedido, IdProducto, cantidad) values (1, 2, 1);
insert into DetallePedidos (IdPedido, IdProducto, cantidad) values (2, 1, 1);
insert into DetallePedidos (IdPedido, IdProducto, cantidad) values (2, 2, 3);





--Pedidos cliente

select p.IdPedido, c.nombre, P.fecha from pedidos p inner join Clientes c on p.IDcliente = c.idCliente


--detalles de pedidos

select p.IdPedido, C.nombre as Cliente, PR.Nombre as Producto, D.Cantidad from DetallePedidos D inner join Pedidos P on D.IdPedido = P.IdPedido inner join Clientes c on P.IDCliente = c.idCliente inner join Productos PR on D.IdProducto = PR.idProducto

--Agregar Nuevo cliente

insert into Clientes (nombre, apellido, email, telefono) values ('Carlos', 'Lopez','juancarlos@gmail.com','5555-9277');

--Crear nuevo pedido

insert into Pedidos (IDcliente, fecha) values (3, '2024-06-03');

--Insertar 2 Productos en el detalle

insert into DetallePedidos (IdPedido, IdProducto, cantidad) values (3, 2, 2);
insert into DetallePedidos (IdPedido, IdProducto, cantidad) values (3, 1, 1);

--Consulta usando inner join

select p.IdPedido, c.nombre, P.fecha from pedidos p inner join Clientes c on p.IDcliente = c.idCliente where c.nombre = 'Carlos'