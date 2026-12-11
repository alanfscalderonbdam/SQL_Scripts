DROP TABLE pub CASCADE CONSTRAINTS;
CREATE TABLE pub (
    cod_pub CHAR(8) NOT NULL,
    nombre CHAR(30) NOT NULL,
    licencia_fiscal CHAR(30) NOT NULL,
    domicilio CHAR(30),
    fecha_apertura DATE DEFAULT SYSDATE NOT NULL,
    horario CHAR(15),
    
    CONSTRAINT pk_pub PRIMARY KEY (cod_pub),
    CONSTRAINT ck_pub_horario CHECK (horario IN ('HOR1', 'HOR2', 'HOR3'))

);