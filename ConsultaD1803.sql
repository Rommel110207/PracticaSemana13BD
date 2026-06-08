Select NombreCliente as 'Cliente', Ciudad as 'Ciudad residencial' from Clientes
order by Ciudad 

select nombrecliente, tipocliente from Clientes
where TipoCliente= 'CEO'

Insert into Clientes (ClienteID, NombreCliente, TipoCliente, Ciudad, Pais)
values(20, N'Rommel', N'Estudiante', N'Managua', N'Nicaragua')


select name from sys.tables;
select VentaID,Fecha , ProductoID Cantidad, PrecioUnitario, (cantidad* PrecioUnitario) as 'Total' from Ventas
