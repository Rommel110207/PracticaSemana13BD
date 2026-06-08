--Pagina I
if not exists (select * from sys.databases where name = 'EmpresaSQL')
begin
create database EmpresaSQL
end
go
use EmpresaSQL 
go


/*Tabla TDepartamento*/

if not exists (select * from sys.tables where name = 'TDepartamento')

begin
create table TDepartamento (nDepartamentoID int identity(1,1) constraint PK_TDepartamento primary key , cNombreDepartamento varchar (100) unique not null)
end 
go

if not exists (select * from sys.tables where name = 'TCargo')
begin
create table TCargo(nCargoID int  identity (1,1) constraint PK_Tcargo primary key, cNombreCargo varchar (100) unique not null)
end
go

if not exists (select * from sys.tables where name = 'TEmpleado')
begin
create table TEmpleado(nEmpleadoID int identity (1,1) constraint PK_Templeado primary key ,cNIF varchar (20)unique, cNombre varchar(15), apellido varchar(20), nDepartamentoID int foreign key references TDepartamento, nCargoID int foreign key references Tcargo, dFechaContratacion date constraint DF_TEmpleado_FechaContratacion default getdate(), nsalario decimal (10,2) check(nsalario>300))
end
go

if not exists (select * from sys.tables where name = 'TProyecto')
begin
create table TProyecto(IDProyecto int identity(1,1) constraint PK_TProyecto primary key)
end
go

-- Agregar campo nombre del proyecto obligatorio
alter table TProyecto add cNombreProyecto varchar(100) not null;
go
-- Agregar fecha de inicio obligatoria
alter table TProyecto add dFechaInicio date not null;
go
-- Agregar fecha de finalización
alter table TProyecto add dFechaFinalizacion date;
go

-- Crear tabla intermedia TEmpleadoProyecto para relación muchos a muchos
if not exists (select * from sys.tables where name = 'TEmpleadoProyecto')
begin
create table TEmpleadoProyecto (
    nEmpleadoID int foreign key references TEmpleado(nEmpleadoID),
    IDProyecto int foreign key references TProyecto(IDProyecto),
    constraint PK_TEmpleadoProyecto primary key (nEmpleadoID, IDProyecto)
)
end
go

--PARTE II ESTRUCTURAS ALTER
--Agregar columna cEmail a TEmpleado
alter table TEmpleado add cEmail varchar(100);
go

--Agregar columna cTelefono
alter table TEmpleado add cTelefono varchar(15);
go

--Modificar longitud de cNombre a 100 caracteres
alter table TEmpleado alter column cNombre varchar(100);
go

--Modificar longitud de apellido a 100 caracteres
alter table TEmpleado alter column apellido varchar(100);
go

--Agregar columna cDireccion
alter table TEmpleado add cDireccion varchar(200);
go

--Agregar columna nEdad
alter table TEmpleado add nEdad int;
go

--Crear restricción CHECK para edades entre 18 y 65 años
alter table TEmpleado add constraint CK_TEmpleado_Edad check (nEdad between 18 and 65);
go

--Agregar restricción UNIQUE al correo electrónico
alter table TEmpleado add constraint UQ_TEmpleado_Email unique (cEmail);
go

--Agregar columna bActivo tipo BIT con valor por defecto 1
alter table TEmpleado add bActivo bit constraint DF_TEmpleado_Activo default 1;
go

--Eliminar la columna cDireccion
alter table TEmpleado drop column cDireccion;
go

--Cambiar el tipo de dato de teléfono a VARCHAR(20)
alter table TEmpleado alter column cTelefono varchar(20);
go

--Agregar columna cGenero
alter table TEmpleado add cGenero char(1);
go

--Agregar restricción CHECK para que el género solo permita M o F
alter table TEmpleado add constraint CK_TEmpleado_Genero check (cGenero in ('M', 'F'));
go

--Agregar columna dFechaNacimiento
alter table TEmpleado add dFechaNacimiento date;
go

--Crear una nueva tabla llamada TSucursal
if not exists (select * from sys.tables where name = 'TSucursal')
begin
create table TSucursal (
    nSucursalID int identity(1,1) constraint PK_TSucursal primary key,
    cNombreSucursal varchar(100) not null
)
end
go

--PARTE III INSERTS

-- 31. Insertar 5 departamentos diferentes
insert into TDepartamento (cNombreDepartamento) values 
('Contabilidad'), ('Sistemas'), ('Recursos Humanos'), ('Ventas'), ('Logistica');
go

-- 32. Insertar 5 cargos diferentes
insert into TCargo (cNombreCargo) values 
('Gerente'), ('Analista'), ('Asistente'), ('Desarrollador'), ('Supervisor');
go

-- 33. Insertar 10 empleados
insert into TEmpleado (cNIF, cNombre, apellido, nDepartamentoID, nCargoID, dFechaContratacion, nsalario, cEmail, cTelefono, nEdad, bActivo, cGenero, dFechaNacimiento) values
('12345678A', 'Juan', 'Perez', 1, 1, '2023-01-15', 1500.00, 'juan.perez@empresa.com', '88881111', 30, 1, 'M', '1993-05-12'),
('23456789B', 'Maria', 'Gomez', 2, 4, '2024-02-10', 1200.00, 'maria.gomez@empresa.com', '88882222', 25, 1, 'F', '1998-08-20'),
('34567890C', 'Carlos', 'Lopez', 2, 2, '2022-05-20', 1100.00, 'carlos.lopez@empresa.com', '88883333', 40, 1, 'M', '1983-11-02'),
('45678901D', 'Ana', 'Martinez', 3, 3, '2021-07-01', 350.00, 'ana.martinez@empresa.com', '88884444', 28, 1, 'F', '1995-03-15'),
('56789012E', 'Luis', 'Rodriguez', 4, 5, '2025-09-15', 950.00, 'luis.rodriguez@empresa.com', '88885555', 35, 1, 'M', '1989-12-25'),
('67890123F', 'Elena', 'Fernandez', 1, 3, '2020-11-30', 400.00, 'elena.fernandez@empresa.com', '88886666', 50, 1, 'F', '1973-04-05'),
('78901234G', 'Pedro', 'Garcia', 5, 2, '2026-01-10', 1300.00, 'pedro.garcia@empresa.com', '88887777', 45, 1, 'M', '1980-07-19'),
('89012345H', 'Sofia', 'Gutierrez', 2, 4, '2026-03-22', 1600.00, 'sofia.gutierrez@empresa.com', '88888888', 29, 1, 'F', '1996-09-01'),
('90123456I', 'Jorge', 'Sanchez', 4, 3, '2023-04-18', 850.00, 'jorge.sanchez@empresa.com', '88889999', 33, 1, 'M', '1991-01-30'),
('01234567J', 'Lucia', 'Diaz', 5, 5, '2024-06-05', 1050.00, 'lucia.diaz@empresa.com', '88880000', 38, 1, 'F', '1986-10-14');
go

-- 34. Insertar 3 proyectos
insert into TProyecto (cNombreProyecto, dFechaInicio, dFechaFinalizacion) values
('Proyecto Alfa', '2026-01-01', '2026-06-30'),
('Proyecto Beta', '2026-02-15', '2026-12-31'),
('Proyecto Gamma', '2026-03-01', null);
go

-- 35. Asignar empleados a proyectos
insert into TEmpleadoProyecto (nEmpleadoID, IDProyecto) values
(1, 1), (2, 1), (3, 1),
(4, 2), (5, 2),
(6, 3);
go

-- 36. Insertar un empleado utilizando el valor por defecto de fecha
insert into TEmpleado (cNIF, cNombre, apellido, nDepartamentoID, nCargoID, nsalario, cEmail, cTelefono, nEdad, bActivo, cGenero, dFechaNacimiento)
values ('11112222K', 'Miguel', 'Alvarez', 1, 2, 1400.00, 'miguel.alvarez@empresa.com', '99998888', 32, 1, 'M', '1994-02-12');
go

-- 37. Insertar un empleado con correo electrónico
insert into TEmpleado (cNIF, cNombre, apellido, nDepartamentoID, nCargoID, dFechaContratacion, nsalario, cEmail, cTelefono, nEdad, bActivo, cGenero, dFechaNacimiento)
values ('22223333L', 'Laura', 'Torres', 3, 3, '2025-05-05', 600.00, 'laura.torres@empresa.com', '77776666', 27, 1, 'F', '1999-06-18');
go

-- 38. Insertar un empleado sin indicar estado activo
insert into TEmpleado (cNIF, cNombre, apellido, nDepartamentoID, nCargoID, dFechaContratacion, nsalario, cEmail, cTelefono, nEdad, cGenero, dFechaNacimiento)
values ('33334444M', 'Roberto', 'Ruiz', 4, 2, '2025-08-20', 750.00, 'roberto.ruiz@empresa.com', '55554444', 41, 'M', '1985-03-24');
go

-- 39. Insertar registros usando múltiples VALUES
-- Nota: Ya se demostró y aplicó en los puntos 31, 32, 33 y 34 de este script.
go

-- 40. Intentar insertar un salario negativo y analizar el error
-- Descomenta las líneas de abajo si deseas ver cómo el sistema arroja el error de restricción CHECK.
-- insert into TEmpleado (cNIF, cNombre, apellido, nDepartamentoID, nCargoID, nsalario) values ('00000000X', 'Invalido', 'Test', 1, 1, -100);
go


--Parte IV UPDATE


-- 41. Incrementar en 10% el salario de todos los empleados
update TEmpleado set nsalario = nsalario * 1.10;
go

-- 42. Incrementar en 20% el salario de los empleados de un departamento específico
update TEmpleado set nsalario = nsalario * 1.20 where nDepartamentoID = 2;
go

-- 43. Actualizar el correo electrónico de un empleado
update TEmpleado set cEmail = 'juan.perez.nuevo@empresa.com' where cNIF = '12345678A';
go

-- 44. Modificar el cargo de un empleado
update TEmpleado set nCargoID = 1 where cNIF = '23456789B';
go

-- 45. Cambiar el departamento de dos empleados
update TEmpleado set nDepartamentoID = 4 where cNIF in ('34567890C', '45678901D');
go

-- 46. Marcar como inactivos a los empleados con salario inferior a 500
update TEmpleado set bActivo = 0 where nsalario < 500;
go

-- 47. Actualizar la fecha de finalización de un proyecto
update TProyecto set dFechaFinalizacion = '2026-08-31' where IDProyecto = 1;
go

-- 48. Asignar un nuevo proyecto a un empleado
insert into TEmpleadoProyecto (nEmpleadoID, IDProyecto) values (7, 3);
go