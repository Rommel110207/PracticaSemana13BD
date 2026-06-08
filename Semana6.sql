use BDtest

if object_id('Carros') is not null
drop table Carros
begin

create table Carros (id int primary key identity(1,1), marca nvarchar(60) not null, modelo nvarchar(60 ) Unique, estado nvarchar(60) not null, precio int not null )
end


insert into Carros (marca, modelo, estado, precio) values ('Toyota', 'Corolla', 'Nuevo', 20000)
go

insert into Carros (marca, modelo, estado, precio) values ('Honda', 'Civic', 'Usado', 15000)

go

insert into Carros (marca, modelo, estado, precio) values ('Ford', 'Mustang', 'Nuevo', 30000)
go

insert into Carros (marca, modelo, estado, precio) values ('Chevrolet', 'Corvette', 'Nuevo', 25000)



--Diseña un sistema con 2 tablas relacionadas y restricciones.

