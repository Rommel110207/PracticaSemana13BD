-- Created by GitHub Copilot in SSMS - review carefully before executing
IF DB_ID(N'bd_universidad') IS NULL
    CREATE DATABASE bd_universidad;
GO

IF OBJECT_ID(N'bd_universidad.dbo.Carrera', N'U') IS NULL
CREATE TABLE bd_universidad.dbo.Carrera
(
    id_carrera INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Carrera PRIMARY KEY,
    nombre NVARCHAR(50) NOT NULL,
    modalidad NVARCHAR(50) NOT NULL CONSTRAINT CK_Carrera_modalidad CHECK (modalidad IN (N'Presencial', N'Virtual', N'Semipresencial')),
    creditos TINYINT NOT NULL CONSTRAINT CK_Carrera_creditos CHECK (creditos > 0),
    semestres TINYINT NOT NULL CONSTRAINT CK_Carrera_semestres CHECK (semestres BETWEEN 1 AND 10)
);
GO

IF OBJECT_ID(N'bd_universidad.dbo.Estudiante', N'U') IS NULL
CREATE TABLE bd_universidad.dbo.Estudiante
(
    id_estudiante INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Estudiante PRIMARY KEY,
    id_carrera INT NOT NULL,
    carnet NVARCHAR(20) NOT NULL CONSTRAINT UQ_Estudiante_carnet UNIQUE,
    nombre_completo NVARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    genero CHAR(1) NOT NULL CONSTRAINT CK_Estudiante_genero CHECK (genero IN (N'M', N'F')),
    correo_electronico NVARCHAR(100) NOT NULL CONSTRAINT UQ_Estudiante_correo UNIQUE,
    telefono NVARCHAR(15) NOT NULL,
    direccion NVARCHAR(200) NOT NULL,
    CONSTRAINT FK_Estudiante_Carrera FOREIGN KEY (id_carrera)
        REFERENCES bd_universidad.dbo.Carrera(id_carrera)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
);
GO