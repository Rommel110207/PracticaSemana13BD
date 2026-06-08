/* ==========================================================================
   SCRIPT:        bd_universidad.sql
   PROPÓSITO:     Esquema Académico 100% Idempotente (Ejecución Infinita)
   MOTOR:         Microsoft SQL Server 2019/2022
   ========================================================================== */

-- ==========================================================================
-- SECCIÓN DOWN: Limpieza absoluta y liberación de bloqueos de memoria
-- ==========================================================================
use master;
go

-- Forzar el cierre de conexiones activas en SSMS para evitar el error "Database in use"
if db_id(N'Bd_universidad') is not null
begin
    print N'Liberando procesos y eliminando base de datos existente...';
    alter database Bd_universidad set single_user with rollback immediate;
    drop database Bd_universidad;
end
go


-- ==========================================================================
-- SECCIÓN UP: Construcción limpia desde cero
-- ==========================================================================

-- 01. CREACIÓN DE LA BASE DE DATOS
create database Bd_universidad;
go

use Bd_universidad;
go


-- 02. TABLAS INDEPENDIENTES (CREATE TABLE + PK + CHECK)
create table Carrera (
    Id_carrera     int identity(1,1) primary key,
    Nombre         nvarchar(100) not null,
    Duracion_anios tinyint not null, 
    Modalidad      nvarchar(20) not null,
    constraint Ck_modalidad_carrera check (Modalidad in (N'Presencial', N'Virtual', N'Semipresencial'))
);
go

create table Materia (
    Id_materia     int identity(1,1),
    Codigo         nvarchar(10) not null unique,
    Nombre         nvarchar(100) not null,
    Creditos       tinyint not null,
    Semestre       tinyint not null,
    
    -- Definición de PK como constraint al final de la tabla
    constraint Pk_materia primary key (Id_materia),
    constraint Ck_creditos_positivos check (Creditos > 0),
    -- Check implícito (sin nombre) para simular el ejercicio 07
    check (Semestre between 1 and 10)
);
go


-- 03. TABLA DEPENDIENTE - ESTUDIANTE CON FK
create table Estudiante (
    Id_estudiante   int identity(1,1) primary key,
    Carnet          nvarchar(10)  not null unique,
    Nombre_completo nvarchar(150) not null,
    Fecha_nacimiento date          null,
    Email           nvarchar(100) not null unique,
    Id_carrera      int           not null,
    constraint Fk_estudiante_carrera foreign key (Id_carrera)
        references Carrera (Id_carrera)
        on delete no action
        on update cascade
);
go

-- Captura controlada de error de integridad (Debe fallar pero el script continúa)
print N'Ejecutando prueba de FK inválida (Captura controlada)...';
begin try
    insert into Estudiante (Carnet, Nombre_completo, Fecha_nacimiento, Email, Id_carrera)
    values (N'2026-0001', N'Juan Pérez', '2000-01-01', N'juan@univ.edu', 9999);
end try
begin catch
    print N'-> Error esperado capturado exitosamente: ' + error_message();
end catch;
go


-- 04. TABLA PIVOTE (RELACIÓN N:M) - INSCRIPCION
create table Inscripcion (
    Id_inscripcion int identity(1,1) primary key,
    Id_estudiante  int not null,
    Id_materia     int not null,
    Anio           smallint not null,
    Periodo        nvarchar(3) not null,
    Nota_final     decimal(4,2) null, 
    
    constraint Fk_inscripcion_estudiante foreign key (Id_estudiante) references Estudiante(Id_estudiante),
    constraint Fk_inscripcion_materia foreign key (Id_materia) references Materia(Id_materia),
    constraint Ck_periodo_valido check (Periodo in (N'I', N'II', N'III')),
    constraint Ck_anio_valido check (Anio between 2000 and 2099),
    constraint Uq_inscripcion unique (Id_estudiante, Id_materia, Anio, Periodo)
);
go


-- ==========================================================================
-- PARTE II — SENTENCIA ALTER (EVOLUCIÓN DEL ESQUEMA)
-- ==========================================================================

-- 05. AGREGAR COLUMNAS NUEVAS
alter table Estudiante add Telefono nvarchar(20) null;
go

alter table Estudiante 
    add Estado nvarchar(10) not null default N'Activo',
    constraint Ck_estado_valido check (Estado in (N'Activo', N'Inactivo'));
go

alter table Materia add Descripcion nvarchar(max) null;
go


-- 06. MODIFICAR Y RENOMBRAR COLUMNAS
alter table Estudiante alter column Telefono nvarchar(25) null;
go

-- Renombrado seguro de columna
if exists (select 1 from sys.columns where object_id = object_id(N'Carrera') and name = N'Duracion_anios')
begin
    exec sp_rename N'Carrera.Duracion_anios', N'Duracion', N'COLUMN';
end
go

alter table Inscripcion alter column Nota_final decimal(5,2) null;
go


-- 07. GESTIONAR RESTRICCIONES (CONSTRAINTS)
alter table Carrera add constraint Ck_duracion_carrera check (Duracion between 3 and 6);
go

create nonclustered index Ix_estudiante_email on Estudiante (Email);
go

-- Eliminar dinámicamente el Check autogenerado del Semestre
declare @Constraintname nvarchar(250);
select top 1 @Constraintname = name 
from sys.check_constraints 
where parent_object_id = object_id(N'Materia') and definition like N'%Semestre%';

if @Constraintname is not null
begin
    exec (N'alter table Materia drop constraint ' + @Constraintname);
end
go

-- Recrearlo con un nombre explícito estándar
alter table Materia add constraint Ck_semestre_valido check (Semestre between 1 and 10);
go


-- 08. ELIMINAR COLUMNAS CON ALTER
alter table Materia drop column Descripcion;
go


-- ==========================================================================
-- PARTE III — SENTENCIA DROP Y LABORATORIO EXPERIMENTAL
-- ==========================================================================

-- 09. INTENTO DE ELIMINACIÓN ERRÓNEA (ERROR 3726)
print N'Ejecutando prueba de borrado inválido de tabla padre (Captura controlada)...';
begin try
    drop table Carrera;
end try
begin catch
    print N'-> Error 3726 capturado exitosamente: ' + error_message(); 
end catch;
go


-- 10. DEMOSTRACIÓN DE TRUNCATE vs DELETE (Usando tablas de laboratorio)
-- Nota: Usamos tablas _test para no destruir el esquema principal del entregable
create table Carrera_test ( Id_carrera int identity(1,1) primary key, Nombre nvarchar(100) not null );
create table Materia_test ( Id_materia int identity(1,1) primary key, Nombre nvarchar(100) not null );
go

insert into Carrera_test (Nombre) values (N'Sistemas'), (N'Medicina'), (N'Derecho');
go

-- Demostración de que TRUNCATE es transaccional en SQL Server
begin transaction;
    truncate table Carrera_test;
rollback transaction;
go

-- Demostración del comportamiento de IDENTITY
insert into Materia_test (Nombre) values (N'Cálculo'), (N'Física'), (N'Programación');
go

delete from Materia_test;
go

-- El ID continuará en 4 debido al DELETE
insert into Materia_test (Nombre) values (N'Base de Datos I');
select * from Materia_test; 
go

truncate table Materia_test;
go

-- El ID se reinicia a 1 debido al TRUNCATE
insert into Materia_test (Nombre) values (N'Estructuras de Datos');
select * from Materia_test; 
go

-- Limpieza de tablas de laboratorio
drop table Carrera_test;
drop table Materia_test;
go

print N'¡Script ejecutado por completo y sin errores de detención!';