CREATE OR REPLACE PACKAGE BibliotecaPKG AS
    PROCEDURE RegistrarDevolucion(p_id_prestamo IN NUMBER);
    FUNCTION StockTotalAutor(p_id_autor IN NUMBER) RETURN NUMBER;
    PROCEDURE PRC_INFORME_PRESTAMOS(p_estado IN VARCHAR2);
    FUNCTION FNC_PRESTAMOS_PROCESADOS RETURN NUMBER;
END BibliotecaPKG;

CREATE OR REPLACE PACKAGE BODY BibliotecaPKG AS

    v_prestamos_procesados NUMBER := 0;

    -- Función privada 1
    FUNCTION FNC_PRESTAMO_VIGENTE(p_prestamo_id IN NUMBER) RETURN BOOLEAN IS
        v_estado prestamos.estado%TYPE;
    BEGIN
        SELECT estado INTO v_estado FROM prestamos WHERE id_prestamos = p_prestamo_id;
        RETURN v_estado != 'Devuelto';
    END FNC_PRESTAMO_VIGENTE;

    -- Función privada 2
    FUNCTION FNC_TITULO_LIBRO(p_libro_id IN NUMBER) RETURN VARCHAR2 IS
        v_titulo libros.titulo%TYPE;
    BEGIN
        SELECT titulo INTO v_titulo FROM libros WHERE id_libro = p_libro_id;
        RETURN v_titulo;
    END FNC_TITULO_LIBRO;

    -- Implementación pública
    PROCEDURE RegistrarDevolucion(p_id_prestamo IN NUMBER) IS
        v_id_libro prestamos.id_libro%TYPE;
    BEGIN
        SELECT id_libro INTO v_id_libro FROM prestamos WHERE id_prestamos = p_id_prestamo;
        UPDATE prestamos SET estado = 'Devuelto' WHERE id_prestamos = p_id_prestamo;
        UPDATE libros SET cantidad_disponible = cantidad_disponible + 1 WHERE id_libro = v_id_libro;
        COMMIT;
    END RegistrarDevolucion;

    FUNCTION StockTotalAutor(p_id_autor IN NUMBER) RETURN NUMBER IS
        v_total_stock NUMBER;
    BEGIN
        SELECT SUM(cantidad_disponible) INTO v_total_stock FROM libros WHERE id_autor = p_id_autor;
        RETURN NVL(v_total_stock, 0);
    END StockTotalAutor;

    PROCEDURE PRC_INFORME_PRESTAMOS(p_estado IN VARCHAR2) IS
    BEGIN
        FOR r IN (SELECT id_prestamos, id_libro FROM prestamos WHERE estado = p_estado) LOOP
            IF FNC_PRESTAMO_VIGENTE(r.id_prestamos) THEN
                v_prestamos_procesados := v_prestamos_procesados + 1;
                DBMS_OUTPUT.PUT_LINE('Préstamo ' || r.id_prestamos || ' | Libro: ' || FNC_TITULO_LIBRO(r.id_libro));
            END IF;
        END LOOP;
    END PRC_INFORME_PRESTAMOS;

    FUNCTION FNC_PRESTAMOS_PROCESADOS RETURN NUMBER IS
    BEGIN
        RETURN v_prestamos_procesados;
    END FNC_PRESTAMOS_PROCESADOS;

END BibliotecaPKG;

--ORACLE 
create or replace PACKAGE ADMIN.BibliotecaPKG AS
    PROCEDURE RegistrarDevolucion(p_id_prestamo IN NUMBER);
    FUNCTION StockTotalAutor(p_id_autor IN NUMBER) RETURN NUMBER;
    PROCEDURE PRC_INFORME_PRESTAMOS(p_estado IN VARCHAR2);
    FUNCTION FNC_PRESTAMOS_PROCESADOS RETURN NUMBER;
END BibliotecaPKG;

create or replace PACKAGE BODY ADMIN.BibliotecaPKG AS


    v_prestamos_procesados NUMBER := 0;


    -- Función privada 1
    FUNCTION FNC_PRESTAMO_VIGENTE(p_prestamo_id IN NUMBER) RETURN BOOLEAN IS
        v_estado prestamos.estado%TYPE;
    BEGIN
        SELECT estado INTO v_estado FROM prestamos WHERE id_prestamos = p_prestamo_id;
        RETURN v_estado != 'Devuelto';
    END FNC_PRESTAMO_VIGENTE;


    -- Función privada 2
    FUNCTION FNC_TITULO_LIBRO(p_libro_id IN NUMBER) RETURN VARCHAR2 IS
        v_titulo libros.titulo%TYPE;
    BEGIN
        SELECT titulo INTO v_titulo FROM libros WHERE id_libro = p_libro_id;
        RETURN v_titulo;
    END FNC_TITULO_LIBRO;


    -- Implementación pública
    PROCEDURE RegistrarDevolucion(p_id_prestamo IN NUMBER) IS
        v_id_libro prestamos.id_libro%TYPE;
    BEGIN
        SELECT id_libro INTO v_id_libro FROM prestamos WHERE id_prestamos = p_id_prestamo;
        UPDATE prestamos SET estado = 'Devuelto' WHERE id_prestamos = p_id_prestamo;
        UPDATE libros SET cantidad_disponible = cantidad_disponible + 1 WHERE id_libro = v_id_libro;
        COMMIT;
    END RegistrarDevolucion;


    FUNCTION StockTotalAutor(p_id_autor IN NUMBER) RETURN NUMBER IS
        v_total_stock NUMBER;
    BEGIN
        SELECT SUM(cantidad_disponible) INTO v_total_stock FROM libros WHERE id_autor = p_id_autor;
        RETURN NVL(v_total_stock, 0);
    END StockTotalAutor;


    PROCEDURE PRC_INFORME_PRESTAMOS(p_estado IN VARCHAR2) IS
    BEGIN
        FOR r IN (SELECT id_prestamos, id_libro FROM prestamos WHERE estado = p_estado) LOOP
            IF FNC_PRESTAMO_VIGENTE(r.id_prestamos) THEN
                v_prestamos_procesados := v_prestamos_procesados + 1;
                DBMS_OUTPUT.PUT_LINE('Préstamo ' || r.id_prestamos || ' | Libro: ' || FNC_TITULO_LIBRO(r.id_libro));
            END IF;
        END LOOP;
    END PRC_INFORME_PRESTAMOS;


    FUNCTION FNC_PRESTAMOS_PROCESADOS RETURN NUMBER IS
    BEGIN
        RETURN v_prestamos_procesados;
    END FNC_PRESTAMOS_PROCESADOS;


END BibliotecaPKG;