CREATE TABLE avion3(
    modelo char(30) primary key 
    check (modelo = UPPER(modelo))
    
    primary key (modelo)
    );