-- Validar y crear tabla Estudiantes
IF OBJECT_ID('Estudiantes', 'U') IS NULL
BEGIN
    CREATE TABLE Estudiantes (
        id_estudiante INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(50) NOT NULL,
        apellido VARCHAR(50) NOT NULL,
        grado VARCHAR(20),
        CONSTRAINT UQ_Estudiante UNIQUE (nombre, apellido)
    );
    PRINT 'Tabla Estudiantes creada.';
END
ELSE PRINT 'La tabla Estudiantes ya existe.';
GO

-- Validar y crear tabla Bibliotecarios
IF OBJECT_ID('Bibliotecarios', 'U') IS NULL
BEGIN
    CREATE TABLE Bibliotecarios (
        id_bibliotecario INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL
    );
    PRINT 'Tabla Bibliotecarios creada.';
END
ELSE PRINT 'La tabla Bibliotecarios ya existe.';
GO

-- Validar y crear tabla Libros
IF OBJECT_ID('Libros', 'U') IS NULL
BEGIN
    CREATE TABLE Libros (
        codigo_libro INT PRIMARY KEY IDENTITY(1,1),
        titulo VARCHAR(150) NOT NULL,
        autor VARCHAR(100) NOT NULL,
        copias_totales INT NOT NULL,
        copias_disponibles INT NOT NULL,
        disponibilidad BIT DEFAULT 1,
        CONSTRAINT CHK_CopiasTotales CHECK (copias_totales >= 0),
        CONSTRAINT CHK_CopiasDisponibles CHECK (copias_disponibles >= 0 AND copias_disponibles <= copias_totales)
    );
    PRINT 'Tabla Libros creada.';
END
ELSE PRINT 'La tabla Libros ya existe.';
GO

-- Validar y crear tabla Prestamos
IF OBJECT_ID('Prestamos', 'U') IS NULL
BEGIN
    CREATE TABLE Prestamos (
        id_prestamo INT PRIMARY KEY IDENTITY(1,1),
        id_estudiante INT NOT NULL,
        codigo_libro INT NOT NULL,
        id_bibliotecario INT NOT NULL,
        fecha_prestamo DATE DEFAULT GETDATE(),
        fecha_devolucion_esperada DATE NOT NULL,
        fecha_devolucion_real DATE NULL,
        FOREIGN KEY (id_estudiante) REFERENCES Estudiantes(id_estudiante),
        FOREIGN KEY (codigo_libro) REFERENCES Libros(codigo_libro),
        FOREIGN KEY (id_bibliotecario) REFERENCES Bibliotecarios(id_bibliotecario),
        CONSTRAINT CHK_FechaEsperada CHECK (fecha_devolucion_esperada >= fecha_prestamo),
        CONSTRAINT CHK_FechaReal CHECK (fecha_devolucion_real IS NULL OR fecha_devolucion_real >= fecha_prestamo)
    );
    PRINT 'Tabla Prestamos creada.';
END
ELSE PRINT 'La tabla Prestamos ya existe.';
GO


-- Trigger para cuando se presta un libro
IF OBJECT_ID('TRG_PrestarLibro', 'TR') IS NOT NULL
    DROP TRIGGER TRG_PrestarLibro;
GO
CREATE TRIGGER TRG_PrestarLibro
ON Prestamos
AFTER INSERT
AS
BEGIN
    UPDATE Libros
    SET copias_disponibles = copias_disponibles - 1
    FROM Libros
    INNER JOIN inserted ON Libros.codigo_libro = inserted.codigo_libro;
END;
GO

-- Trigger para cuando se devuelve un libro
IF OBJECT_ID('TRG_DevolverLibro', 'TR') IS NOT NULL
    DROP TRIGGER TRG_DevolverLibro;
GO
CREATE TRIGGER TRG_DevolverLibro
ON Prestamos
AFTER UPDATE
AS
BEGIN
    IF UPDATE(fecha_devolucion_real)
    BEGIN
        UPDATE Libros
        SET copias_disponibles = copias_disponibles + 1
        FROM Libros
        INNER JOIN inserted ON Libros.codigo_libro = inserted.codigo_libro
        INNER JOIN deleted ON inserted.id_prestamo = deleted.id_prestamo
        WHERE deleted.fecha_devolucion_real IS NULL 
          AND inserted.fecha_devolucion_real IS NOT NULL;
    END
END;
GO

-- 20 INSERTS DE ESTUDIANTES
INSERT INTO Estudiantes (nombre, apellido, grado) VALUES 
('Carlos', 'Perez', '10mo A'), ('Ana', 'Gomez', '10mo A'), ('Luis', 'Martinez', '10mo B'),
('Maria', 'Rodriguez', '10mo B'), ('Jorge', 'Hernandez', '11mo A'), ('Laura', 'Diaz', '11mo A'),
('Pedro', 'Garcia', '11mo B'), ('Sofia', 'Lopez', '11mo B'), ('Diego', 'Gonzalez', '9no A'),
('Marta', 'Sanchez', '9no A'), ('Raul', 'Torres', '9no B'), ('Lucia', 'Ramirez', '9no B'),
('Andres', 'Flores', '8vo A'), ('Elena', 'Vazquez', '8vo A'), ('Miguel', 'Rivera', '8vo B'),
('Paula', 'Guzman', '8vo B'), ('Jose', 'Ortiz', '7mo A'), ('Carmen', 'Reyes', '7mo A'),
('Fernando', 'Cruz', '7mo B'), ('Patricia', 'Morales', '7mo B');

-- 5 INSERTS DE BIBLIOTECARIOS
INSERT INTO Bibliotecarios (nombre) VALUES 
('Rosaura Jimenez'), ('Roberto Silva'), ('Miriam Delgado'), ('Alberto Suarez'), ('Daniela Castro');

-- 25 INSERTS DE LIBROS
-- Nota: Inicializamos las copias disponibles igual a las totales. Los triggers harán el resto al prestar.
INSERT INTO Libros (titulo, autor, copias_totales, copias_disponibles, disponibilidad) VALUES 
('Cien años de soledad', 'Gabriel Garcia Marquez', 5, 5, 1),
('Don Quijote de la Mancha', 'Miguel de Cervantes', 3, 3, 1),
('El Principito', 'Antoine de Saint-Exupery', 10, 10, 1),
('1984', 'George Orwell', 4, 4, 1),
('Fahrenheit 451', 'Ray Bradbury', 4, 4, 1),
('Matar a un ruiseñor', 'Harper Lee', 3, 3, 1),
('El Señor de los Anillos', 'J.R.R. Tolkien', 6, 6, 1),
('Orgullo y prejuicio', 'Jane Austen', 5, 5, 1),
('La sombra del viento', 'Carlos Ruiz Zafon', 4, 4, 1),
('El Hobbit', 'J.R.R. Tolkien', 7, 7, 1),
('Crimen y castigo', 'Fiodor Dostoievski', 2, 2, 1),
('El alquimista', 'Paulo Coelho', 8, 8, 1),
('Rayuela', 'Julio Cortazar', 3, 3, 1),
('Pedro Paramo', 'Juan Rulfo', 5, 5, 1),
('Los juegos del hambre', 'Suzanne Collins', 6, 6, 1),
('Harry Potter y la piedra filosofal', 'J.K. Rowling', 10, 10, 1),
('Crónica de una muerte anunciada', 'Gabriel Garcia Marquez', 4, 4, 1),
('La metamorfosis', 'Franz Kafka', 3, 3, 1),
('El perfume', 'Patrick Suskind', 4, 4, 1),
('Un mundo feliz', 'Aldous Huxley', 3, 3, 1),
('El código Da Vinci', 'Dan Brown', 5, 5, 1),
('La ladrona de libros', 'Markus Zusak', 4, 4, 1),
('Los miserables', 'Victor Hugo', 2, 2, 1),
('Drácula', 'Bram Stoker', 3, 3, 1),
('Frankenstein', 'Mary Shelley', 3, 3, 1);

-- 50 INSERTS DE PRÉSTAMOS
-- Al ejecutar esto, los triggers automáticamente restarán copias de la tabla Libros.
INSERT INTO Prestamos (id_estudiante, codigo_libro, id_bibliotecario, fecha_prestamo, fecha_devolucion_esperada, fecha_devolucion_real) VALUES 
-- Préstamos aún no devueltos (fecha_devolucion_real es NULL)
(1, 1, 1, '2024-03-01', '2024-03-08', NULL), (2, 3, 2, '2024-03-02', '2024-03-09', NULL),
(3, 16, 3, '2024-03-02', '2024-03-09', NULL), (4, 15, 4, '2024-03-03', '2024-03-10', NULL),
(5, 7, 5, '2024-03-03', '2024-03-10', NULL), (6, 5, 1, '2024-03-04', '2024-03-11', NULL),
(7, 10, 2, '2024-03-04', '2024-03-11', NULL), (8, 12, 3, '2024-03-05', '2024-03-12', NULL),
(9, 21, 4, '2024-03-05', '2024-03-12', NULL), (10, 25, 5, '2022-02-11','2022-02-13', NULL),
(11, 2, 1, '2024-02-15', '2024-02-22', NULL), (12, 4, 2, '2024-02-16', '2024-02-23', NULL),
(13, 6, 3, '2024-02-17', '2024-02-24', NULL), (14, 8, 4, '2024-02-18', '2024-02-25', NULL),
(15, 9, 5, '2024-02-19', '2024-02-26', NULL), (16, 11, 1, '2024-02-20', '2024-02-27', NULL),
(17, 13, 2, '2024-02-21', '2024-02-28', NULL), (18, 14, 3, '2024-02-22', '2024-02-29', NULL),
(19, 17, 4, '2024-02-23', '2024-03-01', NULL), (20, 18, 5, '2024-02-24', '2024-03-02', NULL),
(1, 19, 1, '2024-01-10', '2024-01-17', NULL), (2, 20, 2, '2024-01-11', '2024-01-18', NULL),
(3, 22, 3, '2024-01-12', '2024-01-19', NULL), (4, 23, 4, '2024-01-13', '2024-01-20', NULL),
(5, 24, 5, '2024-01-14', '2024-01-21', NULL), (6, 26, 1, '2023-12-15', '2023-12-22', NULL),
(7, 1, 2, '2023-12-16', '2023-12-23', NULL), (8, 3, 3, '2023-12-17', '2023-12-24', NULL),
(9, 16, 4, '2023-12-21', '2023-12-25', NULL)