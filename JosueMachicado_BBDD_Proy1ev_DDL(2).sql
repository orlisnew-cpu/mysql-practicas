CREATE DATABASE ACADEMIA;

USE ACADEMIA;

CREATE TABLE Profesor (
    dni_profesor VARCHAR(9),
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    telefono VARCHAR(15) UNIQUE,
    correo VARCHAR(50) UNIQUE,
    especialidad VARCHAR(30) NOT NULL,
    f_contratacion DATE,
    PRIMARY KEY (dni_profesor)
);

CREATE TABLE Aula (
    numero_aula INT,
    capacidad_max INT NOT NULL,
    PRIMARY KEY (numero_aula),
    CHECK (capacidad_max BETWEEN 1 AND 30)
);

CREATE TABLE Alumno (
    dni_alumno VARCHAR(9),
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    telefono VARCHAR(15) UNIQUE,
    correo VARCHAR(50) UNIQUE,
    f_alta DATE,
    PRIMARY KEY (dni_alumno)
);

CREATE TABLE Curso (
    nombre_curso VARCHAR(50),
    idioma VARCHAR(20) NOT NULL,
    nivel VARCHAR(2) NOT NULL,
    num_plazas INT NOT NULL,
    dni_profesor VARCHAR(9),
    numero_aula INT,

    PRIMARY KEY (nombre_curso),

    CHECK (idioma IN ('Ingles','Frances','Aleman','Italiano')),
    CHECK (nivel IN ('A1','A2','B1','B2','C1','C2')),
    CHECK (num_plazas BETWEEN 1 AND 30),

    FOREIGN KEY (dni_profesor)
        REFERENCES Profesor(dni_profesor)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (numero_aula)
        REFERENCES Aula(numero_aula)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE Matricula (
    dni_alumno VARCHAR(9),
    nombre_curso VARCHAR(50),
    f_inscripcion DATE,
    estado VARCHAR(20),
    calificacion INT,

    PRIMARY KEY (dni_alumno, nombre_curso),

    CHECK (estado IN ('Activa','Finalizada','Cancelada')),
    CHECK (calificacion BETWEEN 0 AND 10),

    FOREIGN KEY (dni_alumno)
        REFERENCES Alumno(dni_alumno)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (nombre_curso)
        REFERENCES Curso(nombre_curso)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);