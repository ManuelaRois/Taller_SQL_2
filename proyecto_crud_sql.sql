-- activar FK en SQLite
PRAGMA foreign_keys = ON;




DROP TABLE IF EXISTS Prestamos;
DROP TABLE IF EXISTS Libros;
DROP TABLE IF EXISTS Estudiantes;

CREATE TABLE Estudiantes (
    id_estudiante INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    carrera TEXT,
    semestre INTEGER
);

CREATE TABLE Libros (
    id_libro INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo TEXT NOT NULL,
    autor TEXT,
    editorial TEXT,
    anio INTEGER,
    disponible INTEGER -- 1 = Sí, 0 = No
);

CREATE TABLE Prestamos (
    id_prestamo INTEGER PRIMARY KEY AUTOINCREMENT,
    id_estudiante INTEGER NOT NULL,
    id_libro INTEGER NOT NULL,
    fecha_prestamo TEXT,       
    fecha_devolucion TEXT,    
    estado TEXT,               
    FOREIGN KEY (id_estudiante) REFERENCES Estudiantes(id_estudiante),
    FOREIGN KEY (id_libro) REFERENCES Libros(id_libro)
);

-- CREATE

INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Manuela','Rois','Ingenieria en desarrollo de software',2);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Maria','Perez','Arquitectura',3);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Juan','Diaz','Criminologia y Criminalistica',1);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Ana','Rodriguez','Medicina',3);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Marta','Restrepo','Arqueologia',1);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Carlos','Lopez','Ingenieria en desarrollo de software',4);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Luisa','Martinez','Psicologia',2);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Andres','Gomez','Ingenieria en desarrollo de software',6);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Sofia','Castro','Medicina',1);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Diego','Ramos','Derecho',5);

INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('1984','George Orwell','Penguin Random House',1949,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Dune','Frank Herbert','Penguin Random House',1986,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Un lugar soleado para gente sombría','Mariana Enriquez','Anagrama',2024,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('We Were Villains','M. L. Rio','Penguin Random House',2017,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('La metamorfosis','Franz Kafka','Penguin Random House',1915,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Uzumaki','Junji Ito','IVREA',2000,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Inicio a la criminologia','Cesare Lombroso','Akademia',1864,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Introduccion a la anatomia','MEDICOS S.A','EDITORIAL UNIVERSITARIA',1864,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Inicio a la arquitectura gótica','Multiples autores','Buenos Aires',2000,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Introduccion a los algoritmos','Alan Turing','Penguin',1945,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Pajaros en la boca','Samantha Schweblin','Penguin Random House',2017,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Las Indignas','Agustina Bazterrica','Alfaguara',2023,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Final del juego y otros cuentos','Julio Cortazar','Alfaguara',1956,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Los juegos del hambre','Suzanne Collins','Penguin Random House',2008,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Relatos fantasticos','Edgar Allan Poe','Penguin Random House',2024,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('El principito','Antoine de Saint-Exupery','Debolsillo',1943,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Chainsawman Tomo 1','Tatsuki Fujimoto','IVREA',2021,0);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Chainsawman Tomo 2','Tatsuki Fujimoto','IVREA',2021,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Chainsawman Tomo 3','Tatsuki Fujimoto','IVREA',2021,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Criminal-Mente: la criminologia como ciencia','Paz Velasco de la Fuente','Booket',2020,0);

INSERT INTO Prestamos (id_estudiante, id_libro, fecha_prestamo, fecha_devolucion, estado) VALUES (1, 2, '2025-09-01','2025-09-08','Devuelto');
INSERT INTO Prestamos (id_estudiante, id_libro, fecha_prestamo, fecha_devolucion, estado) VALUES (2, 4, '2025-09-05','2025-09-12','Pendiente');
INSERT INTO Prestamos (id_estudiante, id_libro, fecha_prestamo, fecha_devolucion, estado) VALUES (3, 5, '2025-08-20','2025-08-27','Devuelto');
INSERT INTO Prestamos (id_estudiante, id_libro, fecha_prestamo, fecha_devolucion, estado) VALUES (1, 11, '2025-09-10','2025-09-17','Pendiente');
INSERT INTO Prestamos (id_estudiante, id_libro, fecha_prestamo, fecha_devolucion, estado) VALUES (7, 16, '2025-09-02','2025-09-09','Devuelto');
INSERT INTO Prestamos (id_estudiante, id_libro, fecha_prestamo, fecha_devolucion, estado) VALUES (8, 18, '2025-09-11','2025-09-18','Pendiente');



INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Valeria','Quintero','Ingenieria en desarrollo de software',1);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Felipe','Sanchez','Economia',2);
INSERT INTO Estudiantes (nombre, apellido, carrera, semestre) VALUES ('Camila','Ortiz','Arquitectura',4);

INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Aprendiendo SQL','Autor Ejemplo','Editorial DB',2019,1);
INSERT INTO Libros (titulo, autor, editorial, anio, disponible) VALUES ('Introduccion a Python','Py Autor','TecnoLibros',2022,1);


INSERT INTO Prestamos (id_estudiante, id_libro, fecha_prestamo, fecha_devolucion, estado) VALUES (11, 21, '2025-09-13','2025-09-20','Pendiente');
INSERT INTO Prestamos (id_estudiante, id_libro, fecha_prestamo, fecha_devolucion, estado) VALUES (12, 22, '2025-09-13','2025-09-20','Pendiente');

-- READ

SELECT * FROM Estudiantes;

SELECT * FROM Libros WHERE disponible = 1;

SELECT p.id_prestamo, e.nombre || ' ' || e.apellido AS estudiante, l.titulo, p.fecha_prestamo, p.fecha_devolucion
FROM Prestamos p
JOIN Estudiantes e ON p.id_estudiante = e.id_estudiante
JOIN Libros l ON p.id_libro = l.id_libro
WHERE p.estado = 'Pendiente';

SELECT p.id_prestamo, e.nombre, e.apellido, l.titulo, 
       p.fecha_prestamo, p.fecha_devolucion, p.estado
FROM Prestamos p
JOIN Libros l ON p.id_libro = l.id_libro
JOIN Estudiantes e ON p.id_estudiante = e.id_estudiante
WHERE p.id_estudiante = 1;


SELECT carrera, COUNT(*) AS cantidad_estudiantes
FROM Estudiantes
GROUP BY carrera
ORDER BY cantidad_estudiantes DESC;

SELECT * FROM Libros WHERE anio > 2015;

-- UPDATE


UPDATE Prestamos
SET estado = 'Devuelto'
WHERE id_prestamo = 1;



UPDATE Estudiantes
SET semestre = 5
WHERE id_estudiante = 2;



UPDATE Libros
SET autor = 'Autor Actualizado'
WHERE id_libro = 3;


-- D - Delete

DELETE FROM Prestamos
WHERE estado = 'Devuelto';


DELETE FROM Estudiantes
WHERE id_estudiante = 10
  AND id_estudiante NOT IN (SELECT id_estudiante FROM Prestamos);

DELETE FROM Libros
WHERE id_libro = 9
  AND disponible = 0;

