INSERT INTO Pais(Pais) VALUES('Colombia');
INSERT INTO Pais(Pais) VALUES('México');
INSERT INTO Pais(Pais) VALUES('España');
INSERT INTO Pais(Pais) VALUES('Argentina');
INSERT INTO Pais(Pais) VALUES('Estados Unidos');

-- Ciudades
INSERT INTO Ciudad(Ciudad, IdPais) VALUES('Medellín', 1);
INSERT INTO Ciudad(Ciudad, IdPais) VALUES('Bogotá', 1);
INSERT INTO Ciudad(Ciudad, IdPais) VALUES('Ciudad de México', 2);
INSERT INTO Ciudad(Ciudad, IdPais) VALUES('Madrid', 3);
INSERT INTO Ciudad(Ciudad, IdPais) VALUES('Buenos Aires', 4);
INSERT INTO Ciudad(Ciudad, IdPais) VALUES('New York', 5);

-- Editoriales
INSERT INTO Editorial(Editorial, IdCiudad) VALUES('Editorial Planeta', 4);
INSERT INTO Editorial(Editorial, IdCiudad) VALUES('Editorial Norma', 1);
INSERT INTO Editorial(Editorial, IdCiudad) VALUES('Penguin Random House', 6);
INSERT INTO Editorial(Editorial, IdCiudad) VALUES('Alfaguara', 5);

-- Autores
INSERT INTO Autor(Nombre, IdPais) VALUES('Gabriel García Márquez', 1);
INSERT INTO Autor(Nombre, IdPais) VALUES('Mario Vargas Llosa', 4);
INSERT INTO Autor(Nombre, IdPais) VALUES('Isabel Allende', 3);
INSERT INTO Autor(Nombre, IdPais) VALUES('Stephen King', 5);
INSERT INTO Autor(Nombre, IdPais) VALUES('Carlos Fuentes', 2);

-- Temas
INSERT INTO Tema(Tema) VALUES('Novela');
INSERT INTO Tema(Tema) VALUES('Realismo mágico');
INSERT INTO Tema(Tema) VALUES('Terror');
INSERT INTO Tema(Tema) VALUES('Historia');
INSERT INTO Tema(Tema) VALUES('Fantasía');

-- Libro
INSERT INTO Libro(Titulo, Edicion, Año, IdEditorial, Paginas, Signatura, ISBN) 
VALUES('Cien Años de Soledad', '1ra', 1967, 2, 471, '863.44 G216', '978-0307474728');

INSERT INTO Libro(Titulo, Edicion, Año, IdEditorial, Paginas, Signatura, ISBN) 
VALUES('La Ciudad y los Perros', '2da', 1963, 1, 408, '863.44 V297', '978-8432224563');

INSERT INTO Libro(Titulo, Edicion, Año, IdEditorial, Paginas, Signatura, ISBN) 
VALUES('La Casa de los Espíritus', '1ra', 1982, 1, 490, '863.44 A438', '978-0553383805');

INSERT INTO Libro(Titulo, Edicion, Año, IdEditorial, Paginas, Signatura, ISBN) 
VALUES('It', '1ra', 1986, 3, 1138, '813.54 K58', '978-1501142970');

INSERT INTO Libro(Titulo, Edicion, Año, IdEditorial, Paginas, Signatura, ISBN) 
VALUES('La Muerte de Artemio Cruz', '1ra', 1962, 4, 350, '863.44 F981', '978-0374511715');

-- Relación Libro-Autor
INSERT INTO LibroAutor(IdLibro, IdAutor) VALUES(1, 1); 
INSERT INTO LibroAutor(IdLibro, IdAutor) VALUES(2, 2); 
INSERT INTO LibroAutor(IdLibro, IdAutor) VALUES(3, 3); 
INSERT INTO LibroAutor(IdLibro, IdAutor) VALUES(4, 4); 
INSERT INTO LibroAutor(IdLibro, IdAutor) VALUES(5, 5); 

-- Relación Libro-Tema
INSERT INTO LibroTema(IdLibro, IdTema) VALUES(1, 1);
INSERT INTO LibroTema(IdLibro, IdTema) VALUES(1, 2);
INSERT INTO LibroTema(IdLibro, IdTema) VALUES(2, 1);
INSERT INTO LibroTema(IdLibro, IdTema) VALUES(3, 1);
INSERT INTO LibroTema(IdLibro, IdTema) VALUES(3, 5);
INSERT INTO LibroTema(IdLibro, IdTema) VALUES(4, 3);
INSERT INTO LibroTema(IdLibro, IdTema) VALUES(5, 4);