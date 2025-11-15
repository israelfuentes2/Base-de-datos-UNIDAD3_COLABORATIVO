
-- SQL Modelo Final Finanzas Familiares (Unidad 3)
CREATE DATABASE u3_finanzas;
USE u3_finanzas;

CREATE TABLE Ciudad(
 idCiudad INT AUTO_INCREMENT PRIMARY KEY,
 nombreCiudad VARCHAR(100),
 departamento VARCHAR(100)
);

CREATE TABLE Miembro(
 idMiembro INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(120),
 tipoMiembro VARCHAR(50),
 fechaNac DATE,
 idCiudad INT,
 FOREIGN KEY(idCiudad) REFERENCES Ciudad(idCiudad)
);

CREATE TABLE Ingreso(
 idIngreso INT AUTO_INCREMENT PRIMARY KEY,
 idMiembro INT,
 tipoIngreso VARCHAR(80),
 monto DECIMAL(10,2),
 fechaIngreso DATE,
 FOREIGN KEY(idMiembro) REFERENCES Miembro(idMiembro)
);

CREATE TABLE Gasto(
 idGasto INT AUTO_INCREMENT PRIMARY KEY,
 idMiembro INT,
 categoria VARCHAR(80),
 valor DECIMAL(10,2),
 fechaGasto DATE,
 FOREIGN KEY(idMiembro) REFERENCES Miembro(idMiembro)
);
