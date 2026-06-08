select ContactName as N'Nombres' , City as N'Ciudad' from dbo.Customers order by Ciudad desc



select LOWER (ContactName) as N'Contacto' from dbo.Customers order by Contacto desc


select ContactName as N'Contacto' from Customers where ContactName like '%Y%' order by Contacto desc

--Mostrar la cantidad de clientes por ciudad
Select top 3 city, count(*) as N'Cantidad de clientes' from Customers group by City  order by [Cantidad de clientes] desc


--Mostrar los clientes que viven en San Francisco, Bruxelles, Buenos Aires y Sevilla

select *  from Customers where City in ('San Francisco', 'Bruxelles', 'Buenos Aires', 'Sevilla') order by City desc

select ContactName as N'Nombre', country as N'Pais' from Customers where Country not in ('Mexico', 'Germany', 'UK')