/*Mostrar clientes por ciudad*/

select Upper(c.Nombre) as Ciudad, Upper(cl.Nombres+ '  ' + cl.Apellidos) as Cliente from dbo.Clientes cl join dbo.Ciudades c on cl.CiudadID = c.CiudadID order by c.Nombre, cl.Apellidos, cl.Nombres asc


/*Mostrar Clientes de esteli y granada*/

select Upper(c.Nombre) as Ciudad, Upper(cl.Nombres+ '  ' + cl.Apellidos) as Cliente from dbo.Clientes cl join dbo.Ciudades c on cl.CiudadID = c.CiudadID where c.Nombre in ('ESTELÍ', 'GRANADA') order by c.Nombre, cl.Apellidos, cl.Nombres asc


/*Mostrar Clientes que no viven en managua y granada*/

select Upper(c.Nombre) as Ciudad, Upper(cl.Nombres+ '  ' + cl.Apellidos) as Cliente from dbo.Clientes cl join dbo.Ciudades c on cl.CiudadID = c.CiudadID where c.Nombre not in ('MANAGUA', 'GRANADA') order by c.Nombre, cl.Apellidos, cl.Nombres asc

/*Mostrar empleados mayores a 40 y apellidos Ramirez*/
select nombres, apellidos, fechanacimiento, datediff(year, fechanacimiento, getDate())as Edad from empleados where apellidos like '%RAMÍREZ%' and datediff(year, fechanacimiento, getDate()) > 15 order by apellidos, nombres asc

/*Mostrar Empleados que vivan en Managua y hayan nacido entre 1980 y 2000*/

select nombres, apellidos, fechanacimiento, datediff(year, fechanacimiento, getDate())as Edad from empleados e join ciudades c on e.CiudadID = c.CiudadID where c.Nombre = 'MANAGUA' and fechanacimiento between '1980-01-01' and '2000-12-31' order by apellidos, nombres asc

/*Crear un correo para los clientes las primeras 3 letras de su nombre seguido de un punto y las ultimas letras del apellido seguido de un punto las primeras 2 letras de la ciudad donde vive seguido de @uamv.edu.ni*/

select Upper(cl.Nombres) as Nombre, Upper(cl.Apellidos) as Apellido, Upper(c.Nombre) as Ciudad, Upper(LEFT(cl.Nombres, 3) + '.' + RIGHT(cl.Apellidos, 3 ) + '.' + LEFT(c.Nombre, 2) + '@uamv.edu.ni') as Correo from dbo.Clientes cl join dbo.Ciudades c on cl.CiudadID = c.CiudadID order by cl.Apellidos, cl.Nombres asc 


select cl.nombres as Nombre, cl.Apellidos as Apellido, c.Nombre as Ciudad, LEFT(cl.Nombres, 3) + '.' + RIGHT(cl.Apellidos, 3 ) + '.' + LEFT(c.Nombre, 2) + '@uamv.edu.ni' as Correo from dbo.Clientes cl join dbo.Ciudades c on cl.CiudadID = c.CiudadID order by cl.Apellidos, cl.Nombres asc