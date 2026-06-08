/*ingresar registros*/

insert into Ciudades (nombre) values('Masaya'), ('Jinotepe'), ('Chontales'), ('Carazo')

go


insert into Facultades (nombre, codigo) values('Facultad de Ingieneria y Arquitectura', 'FIA'), ('Facultad de Medicina', 'FMED'),  ('Facultad de Ciencias Administrativas y Empresariales', 'FCAE')

go

insert into Carreras(nombre_carrera, id_carrera, precio) values('Ingieneria de Sistemas',1,120), ('Administracion de empresas',2,112), ('Odontologia', 3, 340)
go


insert into Estudiantes(nombres, apellidos, direccion, sexo, ciudad) values('Juan', 'Perez', 'Calle 123', 1, 1), ('Maria', 'Gomez', 'Avenida 456', 1, 2), ('Carlos', 'Lopez', 'Calle 789', 1, 3)
go

insert into Matriculas(id_estudiante, id_carrera) values(1, 1), (2, 2), (3, 3), (1, 2), (2, 3), (3, 1), (1, 3), (2, 1), (3, 2),(4, 1), (5, 2), (6, 3), (7, 1), (8, 2), (9, 3), (10, 1), (11, 2), (12, 3), (13, 1), (14, 2), (15, 3), (16, 1), (17, 2), (18, 3), (19, 1), (20, 2), (21, 3), (22, 1), (23, 2), (24, 3), (25, 1), (26, 2), (27, 3)
go