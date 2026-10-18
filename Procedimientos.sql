-- Sin parámetro: Resumen impreso del sistema
CREATE OR REPLACE PROCEDURE PRC_INFORME_GENERAL_CATALOGO AS
    v_total_libros  NUMBER;
    v_total_autores NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_total_libros FROM libros;
    SELECT COUNT(*) INTO v_total_autores FROM autores;
    DBMS_OUTPUT.PUT_LINE('=== RESUMEN GENERAL DE BIBLIOTECA ===');
    DBMS_OUTPUT.PUT_LINE('Autores registrados: ' || v_total_autores);
    DBMS_OUTPUT.PUT_LINE('Títulos en catálogo: ' || v_total_libros);
END PRC_INFORME_GENERAL_CATALOGO;

-- Con parámetro: Resumen por Autor
CREATE OR REPLACE PROCEDURE PRC_RESUMEN_AUTOR (p_id_autor IN NUMBER) AS
    v_nombre autores.nombre%TYPE;
    v_total  NUMBER;
BEGIN
    SELECT nombre INTO v_nombre FROM autores WHERE id_autor = p_id_autor;
    SELECT COUNT(*) INTO v_total FROM libros WHERE id_autor = p_id_autor;
    DBMS_OUTPUT.PUT_LINE('Autor: ' || v_nombre || ' | Libros: ' || v_total);
END PRC_RESUMEN_AUTOR;

-- Con parámetro: Resumen por Usuario
CREATE OR REPLACE PROCEDURE PRC_RESUMEN_USUARIO (p_id_usuario IN NUMBER) AS
    v_nombre usuarios.nombre%TYPE;
    v_total  NUMBER;
BEGIN
    SELECT nombre INTO v_nombre FROM usuarios WHERE id_usuario = p_id_usuario;
    SELECT COUNT(*) INTO v_total FROM prestamos WHERE id_usuario = p_id_usuario;
    DBMS_OUTPUT.PUT_LINE('Usuario: ' || v_nombre || ' | Préstamos: ' || v_total);
END PRC_RESUMEN_USUARIO;

-- Con parámetro: Devolución de préstamo
CREATE OR REPLACE PROCEDURE RegistrarDevolucion (p_id_prestamo IN NUMBER) AS
    v_id_libro prestamos.id_libro%TYPE;
BEGIN
    SELECT id_libro INTO v_id_libro FROM prestamos WHERE id_prestamos = p_id_prestamo;
    UPDATE prestamos SET estado = 'Devuelto' WHERE id_prestamos = p_id_prestamo;
    UPDATE libros SET cantidad_disponible = cantidad_disponible + 1 WHERE id_libro = v_id_libro;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Devolución registrada con éxito. Préstamo: ' || p_id_prestamo);
END RegistrarDevolucion;

--ORACLE
create or replace PROCEDURE ADMIN.PRC_INFORME_GENERAL_CATALOGO AS
    v_total_libros  NUMBER;
    v_total_autores NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_total_libros FROM libros;
    SELECT COUNT(*) INTO v_total_autores FROM autores;
    DBMS_OUTPUT.PUT_LINE('=== RESUMEN GENERAL DE BIBLIOTECA ===');
    DBMS_OUTPUT.PUT_LINE('Autores registrados: ' || v_total_autores);
    DBMS_OUTPUT.PUT_LINE('Títulos en catálogo: ' || v_total_libros);
END PRC_INFORME_GENERAL_CATALOGO;

create or replace PROCEDURE ADMIN.PRC_RESUMEN_AUTOR (p_id_autor IN NUMBER) AS
    v_nombre autores.nombre%TYPE;
    v_total  NUMBER;
BEGIN
    SELECT nombre INTO v_nombre FROM autores WHERE id_autor = p_id_autor;
    SELECT COUNT(*) INTO v_total FROM libros WHERE id_autor = p_id_autor;
    DBMS_OUTPUT.PUT_LINE('Autor: ' || v_nombre || ' | Libros: ' || v_total);
END PRC_RESUMEN_AUTOR;



create or replace PROCEDURE ADMIN.PRC_RESUMEN_USUARIO (p_id_usuario IN NUMBER) AS
    v_nombre usuarios.nombre%TYPE;
    v_total  NUMBER;
BEGIN
    SELECT nombre INTO v_nombre FROM usuarios WHERE id_usuario = p_id_usuario;
    SELECT COUNT(*) INTO v_total FROM prestamos WHERE id_usuario = p_id_usuario;
    DBMS_OUTPUT.PUT_LINE('Usuario: ' || v_nombre || ' | Préstamos: ' || v_total);
END PRC_RESUMEN_USUARIO;



create or replace PROCEDURE ADMIN.RegistrarDevolucion (p_id_prestamo IN NUMBER) AS
    v_id_libro prestamos.id_libro%TYPE;
BEGIN
    SELECT id_libro INTO v_id_libro FROM prestamos WHERE id_prestamos = p_id_prestamo;
    UPDATE prestamos SET estado = 'Devuelto' WHERE id_prestamos = p_id_prestamo;
    UPDATE libros SET cantidad_disponible = cantidad_disponible + 1 WHERE id_libro = v_id_libro;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Devolución registrada con éxito. Préstamo: ' || p_id_prestamo);
END RegistrarDevolucion;