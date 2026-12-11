CREATE TABLE avionA(
    modelo char(30)
    check (modelo = UPPER(modelo))
);