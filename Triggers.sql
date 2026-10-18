-- Trigger 1: BEFORE INSERT ON PRESTAMOS (Fila - Regla de Negocio y Rechazo)
CREATE OR REPLACE TRIGGER trg_validar_stock_prestamo
BEFORE INSERT ON prestamos
FOR EACH ROW
DECLARE
    v_stock NUMBER;
BEGIN
    SELECT cantidad_disponible INTO v_stock FROM libros WHERE id_libro = :NEW.id_libro;

    -- Caso Rechazado
    IF v_stock <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'ERROR DE NEGOCIO: No hay stock disponible para este libro.');
    END IF;

    -- Caso Aceptado: Asignación automática de fecha
    IF :NEW.fecha_devolucion IS NULL THEN
        :NEW.fecha_devolucion := :NEW.fecha_prestamo + 10;
    END IF;
END trg_validar_stock_prestamo;

-- Trigger 2: AFTER INSERT OR UPDATE ON PRESTAMOS (Fila - Actualiza inventario)
CREATE OR REPLACE TRIGGER trg_actualizar_stock_libro
AFTER INSERT OR UPDATE OF estado ON prestamos
FOR EACH ROW
BEGIN
    IF INSERTING OR :NEW.estado = 'Activo' THEN
        UPDATE libros SET cantidad_disponible = cantidad_disponible - 1 WHERE id_libro = :NEW.id_libro;
    ELSIF UPDATING AND :NEW.estado = 'Devuelto' THEN
        UPDATE libros SET cantidad_disponible = cantidad_disponible + 1 WHERE id_libro = :NEW.id_libro;
    END IF;
END trg_actualizar_stock_libro;

-- Trigger 3: AFTER INSERT OR UPDATE OR DELETE ON PRESTAMOS (Sentencia - Control global)
CREATE OR REPLACE TRIGGER trg_auditoria_prestamos_stmt
AFTER INSERT OR UPDATE OR DELETE ON prestamos
BEGIN
    IF INSERTING THEN
        DBMS_OUTPUT.PUT_LINE('AUDITORÍA SENTENCIA: Se insertaron registros en PRESTAMOS.');
    ELSIF UPDATING THEN
        DBMS_OUTPUT.PUT_LINE('AUDITORÍA SENTENCIA: Se actualizaron registros en PRESTAMOS.');
    ELSIF DELETING THEN
        DBMS_OUTPUT.PUT_LINE('AUDITORÍA SENTENCIA: Se eliminaron registros en PRESTAMOS.');
    END IF;
END trg_auditoria_prestamos_stmt;

--ORACLE
create or replace TRIGGER ADMIN.trg_actualizar_stock_libro
AFTER INSERT OR UPDATE OF estado ON prestamos
FOR EACH ROW
BEGIN
    IF INSERTING OR :NEW.estado = 'Activo' THEN
        UPDATE libros SET cantidad_disponible = cantidad_disponible - 1 WHERE id_libro = :NEW.id_libro;
    ELSIF UPDATING AND :NEW.estado = 'Devuelto' THEN
        UPDATE libros SET cantidad_disponible = cantidad_disponible + 1 WHERE id_libro = :NEW.id_libro;
    END IF;
END trg_actualizar_stock_libro;



create or replace TRIGGER ADMIN.trg_auditoria_prestamos_stmt
AFTER INSERT OR UPDATE OR DELETE ON prestamos
BEGIN
    IF INSERTING THEN
        DBMS_OUTPUT.PUT_LINE('AUDITORÍA SENTENCIA: Se insertaron registros en PRESTAMOS.');
    ELSIF UPDATING THEN
        DBMS_OUTPUT.PUT_LINE('AUDITORÍA SENTENCIA: Se actualizaron registros en PRESTAMOS.');
    ELSIF DELETING THEN
        DBMS_OUTPUT.PUT_LINE('AUDITORÍA SENTENCIA: Se eliminaron registros en PRESTAMOS.');
    END IF;
END trg_auditoria_prestamos_stmt;



create or replace TRIGGER ADMIN.trg_validar_stock_prestamo
BEFORE INSERT ON prestamos
FOR EACH ROW
DECLARE
    v_stock NUMBER;
BEGIN
    SELECT cantidad_disponible INTO v_stock FROM libros WHERE id_libro = :NEW.id_libro;


    -- Caso Rechazado
    IF v_stock <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'ERROR DE NEGOCIO: No hay stock disponible para este libro.');
    END IF;


    -- Caso Aceptado: Asignación automática de fecha
    IF :NEW.fecha_devolucion IS NULL THEN
        :NEW.fecha_devolucion := :NEW.fecha_prestamo + 10;
    END IF;
END trg_validar_stock_prestamo;