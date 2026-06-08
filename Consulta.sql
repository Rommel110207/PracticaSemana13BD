select * from sys.tables

select * from Customers

select * from Products


--Mostrar el titulo, nombre y apellido de la tabla empleados en una sola columna
select TitleOfCourtesy + N' ' + FirstName + N' ' + LastName as N'Empleado' from Employees

--Muestre solo el nombre que empieza con "A" de la tabla clientes
select FirstName N'Nombre' from Employees where FirstName like 'A%''W%'


