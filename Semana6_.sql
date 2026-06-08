

-- 1. CREACIÓN DE LA BASE DE DATOS
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'BDtest')
BEGIN
    CREATE DATABASE BDtest;
END
GO

-- Usar la base de datos recién creada
USE BDtest;
GO

-- 2. ELIMINACIÓN DE TABLAS (En orden inverso a las dependencias para evitar errores de llaves foráneas)
IF OBJECT_ID('Inscripciones') IS NOT NULL DROP TABLE Inscripciones;
IF OBJECT_ID('Cursos') IS NOT NULL DROP TABLE Cursos;
IF OBJECT_ID('Estudiantes') IS NOT NULL DROP TABLE Estudiantes;
IF OBJECT_ID('Docentes') IS NOT NULL DROP TABLE Docentes;
GO

-- 3. CREACIÓN DE TABLAS PRINCIPALES

-- Tabla Estudiantes
CREATE TABLE Estudiantes (
    id_estudiante INT IDENTITY(1,1) NOT NULL, 
    nombre_estudiante NVARCHAR(40) NOT NULL, 
    apellido_estudiante NVARCHAR(40) NOT NULL, 
    fecha_de_nacimiento DATETIME NOT NULL, 
    correo_estudiante NVARCHAR(80) UNIQUE NOT NULL,
    fecha_creacion DATETIMEOFFSET NOT NULL CONSTRAINT DF_Estudiantes_fecha_creacion DEFAULT (SYSDATETIMEOFFSET()),
    fecha_actualizacion DATETIMEOFFSET NULL, -- NULL porque al crearse no se ha actualizado
    fecha_eliminacion DATETIMEOFFSET NULL,   -- NULL porque al crearse no está eliminado
    CONSTRAINT PK_id_estudiante PRIMARY KEY (id_estudiante)
);
GO

-- Tabla Docentes
CREATE TABLE Docentes (
    id_docente INT IDENTITY(1,1) NOT NULL, 
    nombre_docente NVARCHAR(40) NOT NULL, 
    apellido_docente NVARCHAR(40) NOT NULL, 
    fecha_de_nacimiento DATETIME NOT NULL, 
    correo_docente NVARCHAR(80) UNIQUE NOT NULL,
    fecha_creacion DATETIMEOFFSET NOT NULL CONSTRAINT DF_Docentes_fecha_creacion DEFAULT (SYSDATETIMEOFFSET()),
    fecha_actualizacion DATETIMEOFFSET NULL,
    fecha_eliminacion DATETIMEOFFSET NULL, 
    CONSTRAINT PK_id_docente PRIMARY KEY (id_docente)
);
GO

-- 4. CREACIÓN DE TABLAS PARA LA RELACIÓN (Muchos a Muchos)

-- Tabla Cursos (Relación 1 a Muchos: 1 Docente imparte Muchos Cursos)
CREATE TABLE Cursos (
    id_curso INT IDENTITY(1,1) NOT NULL,
    nombre_curso NVARCHAR(100) NOT NULL,
    id_docente INT NOT NULL, -- Llave foránea hacia Docentes
    fecha_creacion DATETIMEOFFSET NOT NULL CONSTRAINT DF_Cursos_fecha_creacion DEFAULT (SYSDATETIMEOFFSET()),
    CONSTRAINT PK_id_curso PRIMARY KEY (id_curso),
    CONSTRAINT FK_Cursos_Docentes FOREIGN KEY (id_docente) REFERENCES Docentes(id_docente)
);
GO

-- Tabla Inscripciones (Relación Muchos a Muchos: Un Estudiante se inscribe en Muchos Cursos)
CREATE TABLE Inscripciones (
    id_inscripcion INT IDENTITY(1,1) NOT NULL,
    id_estudiante INT NOT NULL, -- Llave foránea hacia Estudiantes
    id_curso INT NOT NULL,      -- Llave foránea hacia Cursos
    fecha_inscripcion DATETIMEOFFSET NOT NULL CONSTRAINT DF_Inscripciones_fecha DEFAULT (SYSDATETIMEOFFSET()),
    CONSTRAINT PK_id_inscripcion PRIMARY KEY (id_inscripcion),
    CONSTRAINT FK_Inscripciones_Estudiantes FOREIGN KEY (id_estudiante) REFERENCES Estudiantes(id_estudiante),
    CONSTRAINT FK_Inscripciones_Cursos FOREIGN KEY (id_curso) REFERENCES Cursos(id_curso)
);
GO
