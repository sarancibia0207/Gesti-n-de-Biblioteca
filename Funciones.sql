-- Con parámetro: Evalúa tramos de inventario
CREATE OR REPLACE FUNCTION FNC_NIVEL_STOCK (
    p_cantidad IN NUMBER
) RETURN VARCHAR2 AS
BEGIN
    IF    p_cantidad >= 80 THEN RETURN 'ALTO';
    ELSIF p_cantidad >= 50 THEN RETURN 'MEDIO';
    ELSE                        RETURN 'BAJO';
    END IF;
END FNC_NIVEL_STOCK;

-- Sin parámetro: Suma total de ejemplares en la biblioteca
CREATE OR REPLACE FUNCTION FNC_TOTAL_LIBROS_CATALOGO 
RETURN NUMBER AS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(cantidad_disponible), 0) INTO v_total FROM libros;
    RETURN v_total;
END FNC_TOTAL_LIBROS_CATALOGO;

-- Con parámetro: Stock por autor
CREATE OR REPLACE FUNCTION StockTotalAutor (
    p_id_autor IN NUMBER
) RETURN NUMBER AS
    v_total_stock NUMBER;
BEGIN
    SELECT SUM(cantidad_disponible) INTO v_total_stock
      FROM libros
     WHERE id_autor = p_id_autor;
    RETURN NVL(v_total_stock, 0);
END StockTotalAutor;

--ORACLE
create or replace FUNCTION ADMIN.FNC_NIVEL_STOCK (
    p_cantidad IN NUMBER
) RETURN VARCHAR2 AS
BEGIN
    IF    p_cantidad >= 80 THEN RETURN 'ALTO';
    ELSIF p_cantidad >= 50 THEN RETURN 'MEDIO';
    ELSE                        RETURN 'BAJO';
    END IF;
END FNC_NIVEL_STOCK;

create or replace FUNCTION ADMIN.FNC_TOTAL_LIBROS_CATALOGO
RETURN NUMBER AS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(cantidad_disponible), 0) INTO v_total FROM libros;
    RETURN v_total;
END FNC_TOTAL_LIBROS_CATALOGO;

create or replace FUNCTION ADMIN.StockTotalAutor (
    p_id_autor IN NUMBER
) RETURN NUMBER AS
    v_total_stock NUMBER;
BEGIN
    SELECT SUM(cantidad_disponible) INTO v_total_stock
      FROM libros
     WHERE id_autor = p_id_autor;
    RETURN NVL(v_total_stock, 0);
END StockTotalAutor;