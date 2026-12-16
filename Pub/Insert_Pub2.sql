-- Por Alan Adrian Fernandez Soto
-- Insert Pub

-- tabla localidad1
INSERT INTO localidad (
    cod_localidad,
    nombre
) VALUES (
    1,
    'Madrid'
);

-- localidad2
INSERT INTO localidad (
    cod_localidad,
    nombre
) VALUES (
    2,
    'Toledo'
);

-- Localidad ERROR
INSERT INTO localidad (
    cod_localidad,
    nombre
) VALUES (
    1,
    'Toledo'
);

-- Tabla PUB1
INSERT INTO pub (
    cod_pub,
    nombre,
    licencia_fiscal,
    domicilio,
    fecha_apertura,
    horario,
    cod_localidad
) VALUES (
    'PUB01', -- cod_pub
    'El Paraiso', -- nombre
    'LF01', -- licencia fiscal
    'Av. España 4', -- domicilio
    '01/01/26', -- fecha apertura
    'HOR2',
    1
);

-- Tabla PUB2
INSERT INTO pub (
    cod_pub,
    nombre,
    licencia_fiscal,
    domicilio,
    fecha_apertura,
    horario,
    cod_localidad
) VALUES (
    'PUB02', -- cod_pub
    'La Macarena', -- nombre
    'LF01', -- licencia fiscal
    'Calle Mayor 1', -- domicilio
    '02/01/26', -- fecha apertura D/M/A
    'HOR1',
    1
);

-- Tabla PUB Error
INSERT INTO pub (
    cod_pub,
    nombre,
    licencia_fiscal,
    domicilio,
    fecha_apertura,
    horario,
    cod_localidad
) VALUES (
    'PUB01', -- cod_pub
    'Ñ', -- nombre
    'LF01', -- licencia fiscal
    '', -- domicilio
    '01/01/26', -- fecha apertura
    'hoor',
    9
);

-- Tabla empleado1
INSERT INTO empleado (
    dni_empleado,
    nombre,
    domicilio
) VALUES (
    'dni1',
    'Juan',
    'Toledo'
);

-- Tabla empleado2
INSERT INTO empleado (
    dni_empleado,
    nombre,
    domicilio
) VALUES (
    'dni2',
    'Jose',
    'Toledo'
);

-- Tabla empleado Error
INSERT INTO empleado (
    dni_empleado,
    nombre,
    domicilio
) VALUES (
    'dni1',
    'Jose',
    'Toledo'
);

-- tabla titular1
INSERT INTO titular (
    dni_titular,
    nombre,
    domicilio,
    cod_pub
) VALUES (
    'dni1',
    'Juan',
    'Toledo',
    'PUB01'
);

-- tabla titular2
INSERT INTO titular (
    dni_titular,
    nombre,
    domicilio,
    cod_pub
) VALUES (
    'dni3',
    'Manolo',
    'madrid',
    'PUB02'
);

-- tabla titular Error
INSERT INTO titular (
    dni_titular,
    nombre,
    domicilio,
    cod_pub
) VALUES (
    'dni1',
    'Sebas',
    'Toledo',
    'PUB90'
);

-- existencias 1
INSERT INTO existencias (
    cod_articulo,
    nombre,
    cantidad,
    precio,
    cod_pub
) VALUES (
    'ex01',
    'frijoles',
    1,
    1,
    'PUB01'
);

-- existencias 2
INSERT INTO existencias (
    cod_articulo,
    nombre,
    cantidad,
    precio,
    cod_pub
) VALUES (
    'ex02',
    'sopas',
    1,
    1,
    'PUB01'
);

-- existencias error
INSERT INTO existencias (
    cod_articulo,
    nombre,
    cantidad,
    precio,
    cod_pub
) VALUES (
    'ex01',
    'frijoles',
    -1,
    -1,
    'PUB11'
);

-- existencias error
INSERT INTO existencias (
    cod_articulo,
    nombre,
    cantidad,
    precio,
    cod_pub
) VALUES (
    'ex01',
    'frijoles',
    0,
    0,
    'PUB11'
);

-- Pub_Empleado1
INSERT INTO pub_empleado (
    cod_pub,
    dni_empleado,
    funcion
) VALUES (
    'PUB01',
    'dni1',
    'SEGURIDAD'
);

-- Pub_Empleado2
INSERT INTO pub_empleado (
    cod_pub,
    dni_empleado,
    funcion
) VALUES (
    'PUB02',
    'dni2',
    'CAMARERO'
);

-- Pub_Empleado Error
INSERT INTO pub_empleado (
    cod_pub,
    dni_empleado,
    funcion
) VALUES (
    'PUB09',
    'dni9',
    'CAMARO'
);
