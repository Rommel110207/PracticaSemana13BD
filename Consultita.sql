select UPPER(nombre_estudiante) + N'' + UPPER  (apellidos_estudiante) as N'NombreCompleto', ciudad as N'Ciudad de origen', year(getdate()) - year(fecha_nacimiento) as N'Edad'
from dbo.Estudiante

select ciudad, count(*) as N'Cantidad' from dbo.Estudiante group by ciudad
select carrera_estudiante as N'Carrera', count(*) as N'Cantidad' from dbo.Estudiante group by carrera_estudiante

select top 3 ciudad, count(*) as N'Cantidad' from dbo.Estudiante group by ciudad order by N'Cantidad' desc

select count(*) as N'Estudiantes'from dbo.Estudiante



select nombre_estudiante, apellidos_estudiante, fecha_nacimiento, carrera_estudiante from dbo.Estudiante

order by carrera_estudiante, apellidos_estudiante, month(fecha_nacimiento)




