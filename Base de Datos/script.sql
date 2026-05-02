CREATE DATABASE IF NOT EXISTS universidad CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE universidad;
CREATE TABLE IF NOT EXISTS alumnos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombres VARCHAR(100) NOT NULL,
  apellidos VARCHAR(100) NOT NULL,
  carnet VARCHAR(50) UNIQUE
);
CREATE TABLE IF NOT EXISTS cursos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  codigo VARCHAR(50) UNIQUE
);
CREATE TABLE IF NOT EXISTS secciones (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  jornada VARCHAR(50)
);
CREATE TABLE IF NOT EXISTS alumnos_cursos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  alumno_id INT NOT NULL,
  curso_id INT NOT NULL,
  UNIQUE KEY uq_alumno_curso (alumno_id, curso_id),
  FOREIGN KEY (alumno_id) REFERENCES alumnos(id) ON DELETE CASCADE,
  FOREIGN KEY (curso_id) REFERENCES cursos(id) ON DELETE RESTRICT
);
CREATE TABLE IF NOT EXISTS alumnos_seccion (
  id INT AUTO_INCREMENT PRIMARY KEY,
  alumno_id INT NOT NULL UNIQUE,
  seccion_id INT NOT NULL,
  FOREIGN KEY (alumno_id) REFERENCES alumnos(id) ON DELETE CASCADE,
  FOREIGN KEY (seccion_id) REFERENCES secciones(id) ON DELETE RESTRICT
);
INSERT INTO cursos (nombre, codigo) VALUES ('Programación I', 'PROG101'), ('Matemáticas I', 'MATE101');
INSERT INTO secciones (nombre, jornada) VALUES ('Sección A', 'Matutina'), ('Sección B', 'Vespertina');
INSERT INTO alumnos (nombres, apellidos, carnet) VALUES ('Ana', 'Gómez', 'A001'), ('Luis', 'Pérez', 'A002');
INSERT INTO alumnos_cursos (alumno_id, curso_id) VALUES (1,1), (2,1);
INSERT INTO alumnos_seccion (alumno_id, seccion_id) VALUES (1,1);