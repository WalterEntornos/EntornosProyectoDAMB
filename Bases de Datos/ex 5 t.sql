CREATE TABLE socios (
    cod_socio NUMERIC(10) PRIMARY KEY,
    nombre_socio VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50),
    limite_credito NUMERIC(10,2)
);

CREATE TABLE ejemplares (
    cod_ejemplar NUMERIC(10) PRIMARY KEY,
    nombre_ejemplar VARCHAR(100) NOT NULL,
    precio_base NUMERIC(10,2) NOT NULL
);

CREATE TABLE alquileres (
    cod_alquiler NUMERIC(10) PRIMARY KEY,
    fecha_alquiler DATE NOT NULL,
    cod_socio NUMERIC(10),
    CONSTRAINT fk_alquileres_socios
        FOREIGN KEY (cod_socio) REFERENCES socios(cod_socio)
);

CREATE TABLE lineas_alquiler (
    cod_alquiler NUMERIC(10),
    cod_ejemplar NUMERIC(10),
    num_dias NUMERIC(10) NOT NULL,
    tarifa_dia NUMERIC(10,2) NOT NULL,
    CONSTRAINT pk_lineas_alquiler PRIMARY KEY (cod_alquiler, cod_ejemplar),
    CONSTRAINT fk_lineas_alquiler_alquileres
        FOREIGN KEY (cod_alquiler) REFERENCES alquileres(cod_alquiler),
    CONSTRAINT fk_lineas_alquiler_ejemplares
        FOREIGN KEY (cod_ejemplar) REFERENCES ejemplares(cod_ejemplar)
);

CREATE TABLE pagos (
    cod_pago NUMERIC(10) PRIMARY KEY,
    cod_socio NUMERIC(10),
    fecha_pago DATE NOT NULL,
    cantidad NUMERIC(10,2) NOT NULL,
    CONSTRAINT fk_pagos_socios
        FOREIGN KEY (cod_socio) REFERENCES socios(cod_socio)
);


INSERT INTO socios (cod_socio, nombre_socio, ciudad, limite_credito) VALUES
(1, 'Javier', 'Malaga', 200.00);

INSERT INTO socios (cod_socio, nombre_socio, ciudad, limite_credito) VALUES
(2, 'Elena', 'Bilbao', 100.00);

INSERT INTO socios (cod_socio, nombre_socio, ciudad, limite_credito) VALUES
(3, 'Raul', 'Murcia', 100.00);

INSERT INTO socios (cod_socio, nombre_socio, ciudad, limite_credito) VALUES
(4, 'Carmen', 'Malaga', 500.00);

INSERT INTO socios (cod_socio, nombre_socio, ciudad, limite_credito) VALUES
(5, 'Diego', 'Zaragoza', 300.00);


INSERT INTO ejemplares (cod_ejemplar, nombre_ejemplar, precio_base) VALUES
(10, 'Manual X', 10.00);

INSERT INTO ejemplares (cod_ejemplar, nombre_ejemplar, precio_base) VALUES
(11, 'Manual Y', 20.00);

INSERT INTO ejemplares (cod_ejemplar, nombre_ejemplar, precio_base) VALUES
(12, 'Manual Z', 30.00);

INSERT INTO ejemplares (cod_ejemplar, nombre_ejemplar, precio_base) VALUES
(13, 'Manual K', 40.00);

INSERT INTO ejemplares (cod_ejemplar, nombre_ejemplar, precio_base) VALUES
(14, 'Manual Q', 50.00);


INSERT INTO alquileres (cod_alquiler, fecha_alquiler, cod_socio) VALUES
(1, DATE '2008-12-01', 1);

INSERT INTO alquileres (cod_alquiler, fecha_alquiler, cod_socio) VALUES
(2, DATE '2009-02-01', 2);

INSERT INTO alquileres (cod_alquiler, fecha_alquiler, cod_socio) VALUES
(3, DATE '2010-05-01', 2);

INSERT INTO alquileres (cod_alquiler, fecha_alquiler, cod_socio) VALUES
(4, DATE '2009-06-10', 4);


INSERT INTO lineas_alquiler (cod_alquiler, cod_ejemplar, num_dias, tarifa_dia) VALUES
(1, 10, 3, 10.00);

INSERT INTO lineas_alquiler (cod_alquiler, cod_ejemplar, num_dias, tarifa_dia) VALUES
(1, 11, 2, 20.00);

INSERT INTO lineas_alquiler (cod_alquiler, cod_ejemplar, num_dias, tarifa_dia) VALUES
(2, 12, 1, 30.00);

INSERT INTO lineas_alquiler (cod_alquiler, cod_ejemplar, num_dias, tarifa_dia) VALUES
(3, 10, 2, 10.00);

INSERT INTO lineas_alquiler (cod_alquiler, cod_ejemplar, num_dias, tarifa_dia) VALUES
(4, 11, 1, 20.00);


INSERT INTO pagos (cod_pago, cod_socio, fecha_pago, cantidad) VALUES
(1, 1, DATE '2008-12-05', 50.00);

INSERT INTO pagos (cod_pago, cod_socio, fecha_pago, cantidad) VALUES
(2, 2, DATE '2009-02-10', 40.00);

INSERT INTO pagos (cod_pago, cod_socio, fecha_pago, cantidad) VALUES
(3, 2, DATE '2010-06-01', 60.00);

INSERT INTO pagos (cod_pago, cod_socio, fecha_pago, cantidad) VALUES
(4, 3, DATE '2009-03-01', 30.00);

--1
SELECT * FROM EJEMPLARES e; 

SELECT * FROM EJEMPLARES  WHERE NOT EXISTS ( 
SELECT lineas_alquiler.COD_EJEMPLAR   FROM LINEAS_ALQUILER 
WHERE ejemplares.COD_EJEMPLAR  = lineas_alquiler.COD_EJEMPLAR )

UPDATE EJEMPLARES ej
SET PRECIO_BASE = PRECIO_BASE * 1.20
WHERE NOT EXISTS (SELECT la.COD_EJEMPLAR  FROM LINEAS_ALQUILER la 
WHERE ej.COD_EJEMPLAR  = la.COD_EJEMPLAR )

SELECT * FROM EJEMPLARES e; 

--2
SELECT min(s.LIMITE_CREDITO) FROM SOCIOS s;

SELECT s.LIMITE_CREDITO 
FROM SOCIOS s  
WHERE s.LIMITE_CREDITO  =(SELECT 
min(s.LIMITE_CREDITO )
FROM SOCIOS s  );

SELECT p.COD_PAGO 
FROM PAGOS p 
WHERE p.COD_PAGO  IN (SELECT s.COD_SOCIO 
FROM  SOCIOS s  
WHERE s.LIMITE_CREDITO  =(SELECT 
min(s.LIMITE_CREDITO )
FROM  SOCIOS s ));

DELETE FROM PAGOS s
WHERE s.cod_pago IN (SELECT s.cod_socio
FROM SOCIOS s 
WHERE s.limite_credito =(SELECT 
min(s.limite_credito)
FROM Socios s ));

SELECT * FROM PAGOS p 

--3
SELECT la.COD_ALQUILER  FROM LINEAS_ALQUILER la
WHERE EXISTS ( SELECT a.COD_ALQUILER  FROM ALQUILERES a
WHERE a.COD_ALQUILER = la.COD_ALQUILER AND a.FECHA_ALQUILER >= DATE '2009-01-01');

ALTER TABLE LINEAS_ALQUILER ADD impuesto NUMBER;

UPDATE LINEAS_ALQUILER la 
SET impuesto = 18 WHERE exists(
SELECT a.COD_ALQUILER  FROM ALQUILERES a
WHERE a.COD_ALQUILER = la.COD_ALQUILER AND a.FECHA_ALQUILER >= DATE '2009-01-01');

UPDATE LINEAS_ALQUILER la 
SET impuesto= 21 WHERE impuesto IS NULL;

SELECT * FROM LINEAS_ALQUILER la 

--4
SELECT * FROM SOCIOS s ;

CREATE TABLE socios_respaldo
AS SELECT * FROM socios 
WHERE ciudad='Malaga';

SELECT * FROM socios_respaldo;

--5
CREATE TABLE socios_resumen
AS SELECT 
s.cod_socio,
s.nombre_socio,
s.ciudad,
count(a.cod_alquiler)AS total_alquileres
FROM socios s 
JOIN alquileres a
ON a.cod_socio = s.cod_socio
GROUP BY 
s.cod_socio, s.nombre_socio, s.ciudad
HAVING count(a.cod_alquiler)>=2;

SELECT * FROM socios_resumen;



