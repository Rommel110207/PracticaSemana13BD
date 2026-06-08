/*El Hospital San Gabriel necesita desarrollar una base de datos para administrar pacientes, médicos, especialidades, citas, habitaciones, medicamentos y tratamientos.

Usted forma parte del equipo de desarrollo encargado de construir la base de datos utilizando sentencias DDL y DML.*/



if not exists (select * from sys.databases where name = 'HospitalBD')
begin
create database HospitalBD;
end
go
use HospitalBD;
go

if not exists (select * from sys.tables where name = 'Pacientes')
begin
create table Pacientes(id_paciente int primary key identity(1,1), nombre_paciente varchar(50) not null, correo_paciente varchar(50) not null unique, edad_paciente int check (edad_paciente >0))
end 
go

if not exists (select * from sys.tables where name = 'Medicos')
begin
create table Medicos(id_medico int primary key identity(1,1), nombre_medico varchar(50) not null, correo_medico varchar(50) not null unique, salario_Medico int check(salario_Medico>0))
end
go

if not exists (select * from sys.tables where name = 'Especialidades')
begin
create table Especialidades(id_especialidad int primary key identity(1,1), nombre_especialidad varchar(60) not null unique)
end

if not exists (select * from sys.tables where name = 'Citas')
begin
create table Citas(id_cita int primary key identity(1,1), id_paciente int not null, id_medico int not null, fecha_cita datetime not null, motivo_cita varchar(60) not null, foreign key (id_paciente) references Pacientes(id_paciente), foreign key (id_medico) references Medicos(id_medico))
end
go

if not exists (select * from sys.tables where name = 'Habitaciones')
begin
create table Habitaciones(id_habitacion int primary key identity(1,1), numero_habitacion int not null unique, tipo_habitacion varchar(30) not null)
end
go

if not exists (select * from sys.tables where name = 'Tratamientos')
begin
create table Tratamientos(id_tratamiento int primary key identity(1,1), id_paciente int not null, id_medico int not null, descripcion_tratamiento varchar(300) not null, fecha_inicio datetime not null, fecha_fin datetime not null, foreign key (id_paciente) references Pacientes(id_paciente), foreign key (id_medico) references Medicos(id_medico))
end
go

if not exists (select * from sys.tables where name = 'Medicamentos')
begin
create table Medicamentos(id_medicamento int primary key identity(1,1), nombre_medicamento varchar(50) not null unique, dosis varchar(300) not null)
end
go

/*Modificaciones:Agregar columna teléfono a Pacientes.
Agregar columna dirección a Pacientes.
Agregar columna género.
Agregar columna tipo_sangre.
Agregar columna fecha_nacimiento.
Modificar tamaño del campo nombre.
Modificar tamaño del campo dirección.
Agregar columna experiencia a Médicos.
Agregar columna turno.
Agregar columna observaciones.
Eliminar columna observaciones.
Agregar columna estado a Citas.
Agregar columna costo_consulta.
Modificar tipo de dato del costo.
Agregar columna disponibilidad a Habitaciones. */


alter table Pacientes add telefono varchar(15) not null;
go
alter table Pacientes add direccion varchar(100) not null;
go
alter table Pacientes add genero varchar(10) not null;
go
alter table Pacientes add tipo_sangre varchar(5) not null;
go
alter table Pacientes add fecha_nacimiento datetime not null;
go
alter table Pacientes alter column nombre_paciente varchar(100) not null;
go
alter table Pacientes alter column direccion varchar(150) not null;
go
alter table Medicos add experiencia int check(experiencia>=0);
go
alter table Medicos add turno varchar(20) not null;
go
alter table Medicos add observaciones varchar(300);
go
alter table Medicos drop column observaciones;
go
alter table Citas add estado varchar(20) not null
go
alter table Citas add costo_consulta decimal(10,2) check(costo_consulta>0)

go
alter table Citas alter column costo_consulta decimal(10,2) check(costo_consulta>0)
go
alter table Habitaciones add disponibilidad bit not null
go

/*Eliminacion de objetos:Eliminar una tabla temporal.
Eliminar una restricción CHECK.
Eliminar una restricción UNIQUE.
Eliminar una columna.
Eliminar una tabla de pruebas.
Crear y eliminar una tabla Auditoria.
Crear y eliminar una tabla Logs.
Eliminar una FOREIGN KEY.
Eliminar una tabla MedicamentosPrueba.
Eliminar una base de datos de pruebas. */

if exists (select * from sys.tables where name = 'TempTable')
begin
	drop table TempTable;
end
go
if exists (select * from sys.check_constraints where name = 'CK_Pacientes_Edad')
begin
	alter table Pacientes drop constraint CK_Pacientes_Edad;
end
go

if exists (select * from sys.indexes where name = 'UQ_Pacientes_Correo')
begin
	alter table Pacientes drop constraint UQ_Pacientes_Correo;
end
go
if exists (select * from sys.columns where name = 'telefono' and object_id = object_id('Pacientes'))
begin
	alter table Pacientes drop column telefono;
end
go
if exists (select * from sys.tables where name = 'TablaPrueba')
begin
	drop table TablaPrueba;
end
go
if exists (select * from sys.tables where name = 'Auditoria')
begin
	drop table Auditoria;
end
go
if exists (select * from sys.tables where name = 'Logs')
begin
	drop table Logs;
end
go
if exists (select * from sys.foreign_keys where name = 'FK_Citas_Pacientes')
begin
	alter table Citas drop constraint FK_Citas_Pacientes;
end
go
if exists (select * from sys.tables where name = 'MedicamentosPrueba')
begin
	drop table MedicamentosPrueba;
end
go
if exists (select * from sys.databases where name = 'BaseDatosPrueba')
begin
	alter database BaseDatosPrueba set single_user with rollback immediate;
	drop database BaseDatosPrueba;
end
go




/*Inserts: Insertar 5 especialidades médicas.
Insertar 10 médicos.
Insertar 20 pacientes.
Insertar 15 citas.
Insertar 10 habitaciones.
Insertar 10 tratamientos.
Insertar 20 medicamentos.
Insertar pacientes con todos los campos.
Insertar médicos especialistas.
Insertar citas con fecha actual.
Insertar citas futuras.
Insertar habitaciones ocupadas.
Insertar habitaciones disponibles.
Insertar tratamientos activos.
Insertar tratamientos finalizados.*/

insert into Especialidades(nombre_especialidad) values ('Cardiología'), ('Neurología'), ('Pediatría'), ('Dermatología'), ('Gastroenterología');
go
insert into Medicos(nombre_medico, correo_medico, salario_Medico, experiencia, turno) values 
('Dr. Luis Montenegro', 'lm@gmail.com', 5000, 10, 'Mañana'),
('Dra. Ana Martinez','am@gail.com ', 5500, 8, 'Tarde'),
('Dr. Carlos Meza','cm@gmail.com ', 6000, 15, 'Noche'),
('Dra. Sofia Ramirez','sm@gmail.com', 5200, 12, 'Mañana'),
('Dr. Juan Garcia','jg@gmail.com', 4800, 5, 'Tarde'),
('Dra. Laura Torres','lt@gmail.com', 5300, 9, 'Noche'),
('Dr. Pedro Sanchez','ps@gmail.com', 6200, 20, 'Mañana'),
('Dra. Maria Lopez','ml@gmail.com', 5100, 7, 'Tarde'),
('Dr. Andres Gomez','ag@gmail.com', 5800, 14, 'Noche'),
('Dra. Elena Diaz','ed@gmail.com', 5400, 11, 'Mañana');
go
insert into Pacientes(nombre_paciente, correo_paciente, edad_paciente, direccion, genero, tipo_sangre, fecha_nacimiento) values 
('Juan Perez', 'jp@gmail,com', 30, 'Calle 123', 'Masculino', 'O+', '1993-05-15'),
('Maria Salgado', 'ms@gmail.com', 25, 'Avenida 456', 'Femenino', 'A+', '1998-08-22'),
('Rommel Muñoz', 'rm@gmail.com', 40, 'Boulevard 789', 'Masculino', 'B+', '1983-11-30'),
('Sofia Torres', 'st@gmail.com', 35, 'Calle 321', 'Femenino', 'AB+', '1988-02-10'),
('Jose Duran', 'jdg@gmail.com', 28, 'Avenida 654', 'Masculino', 'O+', '1944-03-19')



/*UPDATES
Actualizar teléfono de un paciente.
Actualizar dirección de un paciente.
Actualizar salario de un médico.
Actualizar turno de un médico.
Cambiar estado de una cita.
Actualizar costo de consulta.
Actualizar nombre de especialidad.
Actualizar disponibilidad de habitación.
Actualizar tratamiento activo.
Actualizar medicamento.
Actualizar correo de paciente.
Actualizar correo de médico.
Actualizar fecha de cita.
Actualizar experiencia del médico.
Actualizar tipo de sangre.*/

update Pacientes set telefono = '555-1234' where id_paciente = 1;
go
update Pacientes set direccion = 'Calle Nueva 456' where id_paciente = 2;
go
update Medicos set salario_Medico = 6000 where id_medico = 1;
go
update Medicos set turno = 'Tarde' where id_medico = 2;
go
update Citas set estado = 'Confirmada' where id_cita = 1;
go
update Citas set costo_consulta = 150.00 where id_cita = 2;
go
update Especialidades set nombre_especialidad = 'Cardiología Avanzada' where id_especialidad = 1;
go
update Habitaciones set disponibilidad = 0 where id_habitacion = 1;
go
update Tratamientos set descripcion_tratamiento = 'Tratamiento activo para hipertensión' where id_tratamiento = 1;
go
update Medicamentos set dosis = 'Tomar una pastilla cada 8 horas' where id_medicamento = 1;
go
update Pacientes set correo_paciente = 'rm@gmail.com' where id_paciente = 3;
go
update Medicos set correo_medico = 'lmmnegro@gmail.com' where id_medico = 1;
go
update Citas set fecha_cita = '2025-07-01 10:00:00' where id_cita = 1;
go
update Medicos set experiencia = 12 where id_medico = 1;
go
update Pacientes set tipo_sangre = 'A-' where id_paciente = 4;
go


/*DELETE
Eliminar un paciente específico.
Eliminar una cita.
Eliminar un medicamento.
Eliminar una habitación.
Eliminar un tratamiento.
Eliminar citas canceladas.
Eliminar pacientes sin citas.
Eliminar habitaciones vacías.
Eliminar medicamentos vencidos.
Eliminar registros de prueba.*/
delete from Pacientes where id_paciente = 5;
go
delete from Citas where id_cita = 3;
go
delete from Medicamentos where id_medicamento = 5;
go
delete from Habitaciones where id_habitacion = 4;
go
delete from Tratamientos where id_tratamiento = 2;
go
delete from Citas where estado = 'Cancelada';
go
delete from Pacientes where id_paciente not in (select distinct id_paciente from Citas);
go
delete from Habitaciones where disponibilidad = 1;
go
delete from Medicamentos where id_medicamento in (select id_medicamento from Medicamentos where fecha_vencimiento < GETDATE());
go
delete from Logs where fecha < DATEADD(month, -6, GETDATE());
go



/*Consutas
Mostrar todos los pacientes.
Mostrar todos los médicos.
Mostrar todas las especialidades.
Mostrar todas las citas.
Mostrar pacientes ordenados por apellido.
Mostrar médicos ordenados por salario.
Mostrar citas del día actual.
Mostrar habitaciones disponibles.
Mostrar cantidad de pacientes registrados.
Mostrar cantidad de citas por médico.*/

select * from Pacientes;
go
select * from Medicos;
go
select * from Especialidades;
go
select * from Citas;
go
select * from Pacientes order by nombre_paciente;
go
select * from Medicos order by salario_Medico desc;
go
select * from Citas where cast(fecha_cita as date) = cast(getdate() as date);
go
select * from Habitaciones where disponibilidad = 1;
go
select count(*) as Cantidad_Pacientes from Pacientes;
go
select id_medico, count(*) as Cantidad_Citas from Citas group by id_medico;
go

