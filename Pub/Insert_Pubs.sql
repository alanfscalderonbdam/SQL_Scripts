-- 1. Insertar en LOCALIDAD (Tabla padre)
INSERT INTO localidad (cod_localidad, nombre) VALUES (28320, 'Pinto');
INSERT INTO localidad (cod_localidad, nombre) VALUES (28001, 'Madrid');

-- 2. Insertar en EMPLEADO (Tabla padre)
-- Recuerda que en tu script actual la columna se llama 'domiicilio' (con doble i)
INSERT INTO empleado (dni_empleado, nombre, domiicilio) VALUES ('12345678A', 'Carlos Ruiz', 'Calle Mayor 12');
INSERT INTO empleado (dni_empleado, nombre, domiicilio) VALUES ('87654321B', 'Laura Gomez', NULL);

-- 3. Insertar en PUB (Depende de LOCALIDAD)
-- horario solo admite 'HOR1', 'HOR2' o 'HOR3'
INSERT INTO pub (cod_pub, nombre, licencia_fiscal, domicilio, fecha_apertura, horario, cod_localidad) 
VALUES ('PUB001', 'La Taberna', 'LF-998877', 'Av. España 4', TO_DATE('15/05/2023', 'DD/MM/YYYY'), 'HOR1', 28320);

INSERT INTO pub (cod_pub, nombre, licencia_fiscal, domicilio, horario, cod_localidad) 
VALUES ('PUB002', 'El Refugio', 'LF-112233', NULL, 'HOR2', 28001); -- Usa SYSDATE por defecto en fecha_apertura

-- 4. Insertar en TITULAR (Depende de PUB)
INSERT INTO titular (dni_titular, nombre, domicilio, cod_pub) 
VALUES ('11223344C', 'Marcos Perez', 'Calle Real 8', 'PUB001');

-- 5. Insertar en EXISTENCIA (Depende de PUB)
INSERT INTO existencia (cod_articulo, nombre, cantidad, precio, cod_pub) 
VALUES ('ART01', 'Cerveza Barril', 50, 3.50, 'PUB001');

INSERT INTO existencia (cod_articulo, nombre, cantidad, precio, cod_pub) 
VALUES ('ART02', 'Refresco Cola', 120, 2.80, 'PUB002');

-- 6. Insertar en PUB_EMPLEADO (Depende de LOCALIDAD y EMPLEADO según tu tabla)
-- funcion solo admite 'CAMARERO', 'SEGURIDAD' o 'LIMPIEZA'
INSERT INTO pub_empleado (cod_localidad, dni_empleado, funcion) 
VALUES (28320, '12345678A', 'CAMARERO');

INSERT INTO pub_empleado (cod_localidad, dni_empleado, funcion) 
VALUES (28001, '87654321B', 'SEGURIDAD');

-- Guardar los cambios permanentemente en la base de datos
COMMIT;
