--crear base de datos
create database EjemploBD
go
use EjemploBD

go

--crear tabla
create table Ciudades(id_ciudad int primary key identity(1,1), nombre nvarchar(50) not null, createdAT datetime default getdate(), updateAt datetime null, deletedAt datetime null)

go


create table Facultades(id_facultad int primary key identity(1,1), nombre nvarchar(120) not null,codigo nvarchar(30) not null, createdAT datetime default getdate(), updateAt datetime null, deletedAt datetime null)

go



create table Estudiantes(id_estudiante int primary key identity (1, 1 ), nombres nvarchar(30)not null, apellidos nvarchar(50)not null,fecha_de_nacimiento datetime null, direccion nvarchar(70) not null, sexo bit null, ciudad int foreign key references Ciudades(id_ciudad) )

go


create table Carreras(id_carrera int primary key identity(1,1),id_facultad int references Facultades(id), nombre_carrera nvarchar(60)not null, precio decimal(10, 2) null, created_at datetime default getdate(), update_at datetime null, delete_at datetime null)


go


create table Matriculas(id_matricula int primary key identity(1,1), id_estudiante int foreign key references Estudiantes(id_estudiante), id_carrera int foreign key references Carreras(id_carrera), fecha_matricula datetime default getdate(), created_at datetime default getdate(), update_at datetime null, delete_at datetime null)

go