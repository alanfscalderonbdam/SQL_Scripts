-- Creado por Alan Adrian Fernandez Soto.
-- Integridad con Drop Cascade

-- por ref primero localidad antes que pub
DROP TABLE localidad CASCADE CONSTRAINTS;
CREATE TABLE localidad (
    cod_localidad# NUMBER(9) NOT NULL,
    nombre CHAR(30) NOT NULL,
    
    CONSTRAINT PK_cod_localidad# PRIMARY KEY (cod_localidad#)
    
);

DROP TABLE pub CASCADE CONSTRAINTS;
CREATE TABLE pub (
    cod_pub# CHAR(9) NOT NULL,
    nombre CHAR(30) NOT NULL,
    licencia_fiscal CHAR(30) NOT NULL,
    domicilio CHAR(60) NULL, -- Domicilio = Nulo
    fecha_apertura DATE DEFAULT SYSDATE NOT NULL,
    horario CHAR(15) NOT NULL,
    cod_localidad NUMBER(9) NOT NULL, --FK
    
    CONSTRAINT PK_pub# PRIMARY KEY (cod_pub),
    CONSTRAINT FK_pub_LOCALIDAD FOREIGN KEY (cod_localidad#) REFERENCES localidad(cod_localidad#),
    -- horario solo puede ser HOR1,2,3
    CONSTRAINT CK_pub_horario CHECK (horario IN ('HOR1', 'HOR2', 'HOR3'))
    
);

DROP TABLE titular CASCADE CONSTRAINTS;
CREATE TABLE titular (
    dni_titular# CHAR(9) NOT NULL,
    nombre CHAR(30) NOT NULL, 
    domicilio CHAR(60) NULL, --NULO
    cod_pub CHAR(9) NOT NULL, --FK
    
    CONSTRAINT PK_titular# PRIMARY KEY (dni_titular#),
    CONSTRAINT FK_titular_PUB FOREIGN KEY (cod_pub#) REFERENCES pub(cod_pub#)

);

DROP TABLE empleado CASCADE CONSTRAINTS;
CREATE TABLE empleado (
    dni_empleado# CHAR(9) NOT NULL,
    nombre CHAR(30) NOT NULL,
    domiicilio CHAR(60) NULL, --NULO
    
    CONSTRAINT PK_dni_empleado# PRIMARY KEY (dni_empleado#)

);

DROP TABLE existencia CASCADE CONSTRAINTS;
CREATE TABLE existencia (
    cod_articulo# CHAR(9) NOT NULL,
    nombre CHAR(30) NOT NULL,
    cantidad NUMBER(8) NOT NULL,
    precio NUMBER(4,2) NOT NULL,
    cod_pub CHAR (9) NOT NULL, --FK
  
  CONSTRAINT PK_cod_articulo# PRIMARY KEY (cod_articulo#),  
  CONSTRAINT FK_existencia_PUB FOREIGN KEY (cod_pub#) REFERENCES pub(cod_pub#)
  
);


DROP TABLE pub_empleado CASCADE CONSTRAINTS;
CREATE TABLE pub_empleado (
    cod_localidad# NUMBER(9) NOT NULL,
    dni_empleado# CHAR(9) NOT NULL,
    funcion# CHAR (10) NOT NULL, -- Solo puede ser Camarero, seguridad o Limpieza
    
    CONSTRAINT PK_pub_empleado# PRIMARY KEY (cod_localidad#, dni_empleado#, funcion#),
    CONSTRAINT FK_pub_empleado_LOCALIDAD FOREIGN KEY (cod_localidad#) REFERENCES localidad(cod_localidad#),
    CONSTRAINT FK_pub_empleado_EMPLEADO FOREIGN KEY (dni_empleado#) REFERENCES empleado(dni_empleado#),
    CONSTRAINT CK_pub_empleado_funcion CHECK (funcion IN ('CAMARERO', 'SEGURIDAD', 'LIMPIEZA'))
    
);
