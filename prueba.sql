CREATE DATABASE videojuegos;
use videojuegos;
CREATE TABLE empresa(
cod_empresa VARCHAR (7)  PRIMARY KEY,
nombre  VARCHAR(40) NOT NULL,
email  VARCHAR(50) UNIQUE
);
CREATE TABLE  videojuego(
cod_juego VARCHAR(7) PRIMARY KEY,
nombre VARCHAR(25) NOT NULL,
precio INT CHECK(precio>0),
f_lanzamiento DATE,
cod_empresa VARCHAR(7),
FOREIGN KEY (cod_empresa)
REFERENCES  empresa(cod_empresa)
ON DELETE SET NULL
ON UPDATE CASCADE
);

CREATE TABLE cliente(
cod_cliente VARCHAR (7) PRIMARY KEY,
nombre VARCHAR (25) NOT NULL,
DNI  VARCHAR (9)UNIQUE,
edad INT CHECK(edad>=18 AND edad<=100)
);

CREATE TABLE compra(
cod_juego VARCHAR (7),
cod_cliente VARCHAR (7),
PRIMARY KEY(cod_juego,cod_cliente),
FOREIGN KEY (cod_juego)
REFERENCES videojuego(cod_juego),
FOREIGN KEY (cod_cliente)
REFERENCES cliente(cod_cliente)
);
ALTER TABLE cliente
ADD COLUMN correo VARCHAR(50);

ALTER TABLE cliente 
MODIFY COLUMN correo  VARCHAR(100);
ALTER TABLE  cliente
ADD CONSTRAINT edad_ck
CHECK(edad<=100); 

ALTER TABLE empresa
ADD CONSTRAINT email_uq
UNIQUE(email);

ALTER TABLE videojuego
ADD CONSTRAINT empresa_fk
FOREIGN KEY(cod_empresa)
REFERENCES empresa(cod_empresa);

ALTER TABLE cliente
DROP CONSTRAINT edad_ck;
ALTER TABLE cliente
DROP CONSTRAINT edad_ck;



