CREATE TABLE avion(
    modelo char(30) primary key
    check (modelo = UPPER(modelo))
    
    );