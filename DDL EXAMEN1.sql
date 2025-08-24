CREATE DATABASE Examen 1;
GO
USE Examen 1;

-- País
CREATE TABLE Pais(
    Id INT IDENTITY PRIMARY KEY,
    Pais  VARCHAR(100) NOT NULL
);

-- Ciudad
CREATE TABLE Ciudad(
    Id INT IDENTITY PRIMARY KEY,
    Ciudad VARCHAR(100) NOT NULL,
    IdPais INT NOT NULL,
    FOREIGN KEY(IdPais) REFERENCES Pais(Id)
);

-- Editorial
CREATE TABLE Editorial(
    Id INT IDENTITY PRIMARY KEY,
    Editorial VARCHAR(100) NOT NULL,
    IdCiudad INT NOT NULL,
    FOREIGN KEY(IdCiudad) REFERENCES Ciudad(Id)
);

-- Autor
CREATE TABLE Autor(
    Id INT IDENTITY PRIMARY KEY,
    Nombre VARCHAR(150) NOT NULL,
    IdPais INT NOT NULL,
    FOREIGN KEY(IdPais) REFERENCES Pais(Id)
);

-- Tema
CREATE TABLE Tema(
    Id INT IDENTITY PRIMARY KEY,
    Tema VARCHAR(100) NOT NULL
);

-- Libro
CREATE TABLE Libro(
    Id INT IDENTITY PRIMARY KEY,
    Titulo VARCHAR(200) NOT NULL,
    Edicion VARCHAR(50),
    Año INT,
    IdEditorial INT NOT NULL,
    Paginas INT,
    Signatura VARCHAR(50),
    ISBN VARCHAR(20),
    FOREIGN KEY(IdEditorial) REFERENCES Editorial(Id)
);

-- Relación Libro-Autor (N:N)
CREATE TABLE LibroAutor(
    IdLibro INT NOT NULL,
    IdAutor INT NOT NULL,
    PRIMARY KEY(IdLibro, IdAutor),
    FOREIGN KEY(IdLibro) REFERENCES Libro(Id),
    FOREIGN KEY(IdAutor) REFERENCES Autor(Id)
);

-- Relación Libro-Tema (N:N)
CREATE TABLE LibroTema(
    IdLibro INT NOT NULL,
    IdTema INT NOT NULL,
    PRIMARY KEY(IdLibro, IdTema),
    FOREIGN KEY(IdLibro) REFERENCES Libro(Id),
    FOREIGN KEY(IdTema) REFERENCES Tema(Id)
);