CREATE DATABASE IF NOT EXISTS libros;

USE libros;

CREATE TABLE EDITORIALES (
    Nombre_e  VARCHAR(100) PRIMARY KEY,
    Direccion VARCHAR(150) NOT NULL,
    Pais      VARCHAR(60)  NOT NULL,
    Ciudad    VARCHAR(80)  NOT NULL
) ;

CREATE TABLE LIBROS (
    Codigo      INT          PRIMARY KEY,
    Titulo      VARCHAR(150) NOT NULL,
    Num_paginas INT          NOT NULL,
    Editorial   VARCHAR(100) NULL,
    FOREIGN KEY (Editorial) REFERENCES EDITORIALES (Nombre_e)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ;

INSERT INTO EDITORIALES (Nombre_e, Direccion, Pais, Ciudad) VALUES
    ('Universal Books', 'Brown Sq. 23', 'EEUU',   'Los Ángeles'),
    ('Rama',            'Canillas, 144', 'España', 'Madrid'),
    ('Mc Graw-Hill',    'Basauri, 17',   'España', 'Madrid'),
    ('Paraninfo',       'Virtudes, 7',   'España', 'Madrid');

INSERT INTO LIBROS (Codigo, Titulo, Num_paginas, Editorial) VALUES
    (34587,   'Int. Artificial',  50,  'Paraninfo'),
    (1022305, 'Concep. Y Dis.',   48,  'Rama'),
    (493942,  'Turbo C++',        125, 'Mc Graw-Hill'),
    (45307,   'Virus Informát.',  50,  NULL),
    (112313,  'Sist. Informac.',  358, 'Rama');
	
	-- 1. Genera una etiqueta en mayúsculas con el título del libro y su editorial (o 'SIN EDITORIAL' si es NULL), 
	--usando CONCAT, UPPER e IFNULL sobre LIBROS.
		SELECT UPPER(CONCAT(titulo,	'_',IFNULL(Editorial,	'Sin editorial')))
		FROM LIBROS;
-- 2. Obtiene las 3 primeras letras de la ciudad, los 2 últimos caracteres del país y una porción de la dirección
-- sin espacios en los extremos, usando LEFT, RIGHT, SUBSTRING y TRIM sobre EDITORIALES.
	SELECT   LEFT (Ciudad,3),RIGHT (Pais,2),SUBSTRING(Direccion,2,4),TRIM(Direccion)
	FROM EDITORIALES;
-- 3. Muestra el título reemplazando espacios por guiones bajos junto con su longitud en bytes y en caracteres,
-- usando REPLACE, LENGTH y CHAR_LENGTH sobre LIBROS.
		SELECT   REPLACE(titulo, ' ','_'), LENGTH(titulo), CHAR_LENGTH(titulo)
		FROM LIBROS;
-- 4. Normaliza la dirección a minúsculas sustituyendo 'Sq.' por 'Square' y concaténala con la ciudad en minúsculas,
-- usando LOWER, REPLACE y CONCAT sobre EDITORIALES.
SELECT  LOWER(CONCAT(REPLACE(Direccion,	'Sq.',	'Square'),' ',ciudad ))
FROM EDITORIALES;
-- 5. Calcula la diferencia absoluta respecto a 100 páginas, la raíz cuadrada del número de páginas
-- y el resto de dividir las páginas entre 10, usando ABS, SQRT y MOD sobre LIBROS.
	SELECT ABS(100-Num_paginas),SQRT(Num_paginas),MOD(Num_paginas,10)
	FROM LIBROS;
-- 6. Estima los minutos de lectura (Num_paginas / 1.7) redondeando a 2 decimales, hacia arriba y hacia abajo,
-- junto con un puntaje aleatorio del 0 al 100, usando ROUND, CEIL, FLOOR y RAND sobre LIBROS.
	SELECT ROUND(Num_paginas/1.7,2),CEIL(Num_paginas/1.7),FLOOR(Num_paginas/1.7),RAND()*100
	FROM LIBROS;
-- 7. Clasifica cada libro como 'Extenso' o 'Corto' según tenga 100 o más páginas,
-- usando IF sobre LIBROS.
	SELECT IF(Num_paginas>=100,	'Extenso','corto') as comparacion
	FROM LIBROS;

-- 8. Asigna una categoría de extensión según el número de páginas (< 50 'Folleto / Muy corto', <= 150 'Lectura media',
-- resto 'Obra extensa'), usando CASE WHEN sobre LIBROS.
	SELECT CASE WHEN Num_paginas>150 THEN 'Obra extensa' WHEN Num_paginas<50 THEN 'MUY CORTO' 
	ELSE 'LECTURA MEDIA ' END
	FROM LIBROS;
	
-- 9. Muestra la fecha actual, la hora actual y distintas partes de fecha y hora del sistema junto al nombre de la editorial,
-- usando CURDATE, CURTIME, NOW, SYSDATE, YEAR, MONTH, DAY, HOUR, MINUTE, SECOND y EXTRACT sobre EDITORIALES.
		SELECT Nombre_e, CURDATE(),CURTIME(),NOW(),SYSDATE(),YEAR(NOW()),MONTH(NOW()),DAY(NOW()),HOUR(NOW()),MINUTE(NOW()),
		SECOND(NOW()),EXTRACT(YEAR FROM CURDATE())
		FROM EDITORIALES;
-- 10. Calcula una fecha de fin sumando Num_paginas días a '2026-01-01', el último día de ese mes, los días transcurridos,
-- las horas desde '2026-01-01 09:00:00' y los meses entre dos periodos, usando ADDDATE, LAST_DAY, DATEDIFF, TIMESTAMPDIFF y PERIOD_DIFF sobre LIBROS
	SELECT ADDDATE('2026-01-01', Num_paginas) as pa,LAST_DAY(ADDDATE('2026-01-01', Num_paginas)) as pe,DATEDIFF(ADDDATE('2026-01-01', Num_paginas), '2026-01-01') as pii,
	TIMESTAMPDIFF(HOUR, '2026-01-01 09:00:00', ADDDATE('2026-01-01', Num_paginas))  as po ,PERIOD_DIFF(202612, 202601) as pep
	FROM LIBROS; 