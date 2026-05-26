-- ActoresI --
-- Secretario --
CREATE OR REPLACE PACKAGE BODY PA_SECRETARIO IS
    PROCEDURE AD_CITAS(xfecha IN DATE, xHora IN TIMESTAMP, xMotivoConsulta IN VARCHAR, xOdontologo IN VARCHAR, xSede IN VARCHAR, xIdCita IN NUMBER, xCedulaPaciente IN NUMBER) IS
    BEGIN
        INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente)
        VALUES (xFecha, xHora, xMotivoConsulta, xOdontologo, xSede, xIdCita, xCedulaPaciente);
        COMMIT;
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Error: La cita a insertar del paciente con id ' || xIdCita || ' ya existe en la base de datos.');
    END AD_CITAS;
    
    FUNCTION CO_CITAS(xFecha IN DATE, xHora IN TIMESTAMP, xOdontologo IN VARCHAR, xSede IN VARCHAR) RETURN SYS_REFCURSOR IS citas_cursor SYS_REFCURSOR;
    BEGIN
        OPEN citas_cursor FOR
            SELECT *
            FROM CITAS
            WHERE fecha = xFecha AND hora = xHora AND odontologo = xOdontologo AND sede = xSede;
        RETURN citas_cursor;
    END CO_CITAS;
    
    PROCEDURE MOD_CITAS(xFecha IN DATE, xHora IN TIMESTAMP, xOdontologo IN VARCHAR, xSede IN VARCHAR, xIdCita IN NUMBER) IS
    BEGIN
        UPDATE CITAS
        SET fecha = xFecha, hora = xHora, odontologo = xOdontologo, sede = xSede
        WHERE idCita = xIdCita;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('La cita no ha sido encontrada en la base de datos.');
    END MOD_CITAS;
    
    PROCEDURE EL_CITAS(xIdCita IN NUMBER) IS
    BEGIN
        DELETE FROM CITAS
        WHERE idCita = xIdCita;
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN ROLLBACK;
        RAISE;
    END EL_CITAS;
    
    PROCEDURE AD_PACIENTES(xNombre IN VARCHAR, xApellido IN VARCHAR, xCedulaPaciente IN NUMBER, xTelefono IN NUMBER, xCorreo IN VARCHAR, xIdPaciente IN VARCHAR, xCedulaOdontologo IN NUMBER) IS
    BEGIN
        INSERT INTO PACIENTES (nombre, apellido, cedulaPaciente, telefono, correo, idPaciente, cedulaOdontologo)
        VALUES (xNombre, xApellido, xCedulaPaciente, xTelefono, xCorreo, xIdPaciente, xCedulaOdontologo);
        COMMIT;
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Error: El paciente con cedula ' || xCedulaPaciente || ' ya existe en la base de datos.');
    END AD_PACIENTES;
    
    FUNCTION CO_PACIENTES(xCedulaPaciente IN NUMBER) RETURN SYS_REFCURSOR IS pacientes_cursor SYS_REFCURSOR;
    BEGIN
        OPEN pacientes_cursor FOR
            SELECT *
            FROM PACIENTES
            WHERE cedulaPaciente = xCedulaPaciente;
        RETURN pacientes_cursor;
    END CO_PACIENTES;
    
    PROCEDURE MOD_PACIENTES(xTelefono IN NUMBER, xCorreo IN VARCHAR, xCedulaPaciente IN NUMBER) IS
    BEGIN
        UPDATE PACIENTES
        SET telefono = xTelefono, correo = xCorreo
        WHERE cedulaPaciente = xCedulaPaciente;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('El paciente no ha sido encontrado en la base de datos.');
    END MOD_PACIENTES;
    
    PROCEDURE AD_PAGOS(xIdPago IN NUMBER, xIdCita IN NUMBER, xFechaPago IN DATE, xCorreoPaciente IN VARCHAR, xCedulaPaciente IN NUMBER, xMonto IN NUMBER, xMotivoPago IN VARCHAR, xNumeroFacturaElectronica IN NUMBER, xNumeroFacturaConsultorio IN NUMBER) IS
    BEGIN
        INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio)
        VALUES (xIdPago, xIdCita, xFechaPago, xCorreoPaciente, xCedulaPaciente, xMonto, xMotivoPago, xNumeroFacturaElectronica, xNumeroFacturaConsultorio);
        COMMIT;
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Error: El pago con id ' || xIdPago || ' ya existe en la base de datos.');
    END AD_PAGOS;
    
    FUNCTION CO_PAGOS(xIdPago IN NUMBER) RETURN SYS_REFCURSOR IS pagos_cursor SYS_REFCURSOR;
    BEGIN
        OPEN pagos_cursor FOR
            SELECT *
            FROM PAGOS
            WHERE idPago = xIdPago;
        RETURN pagos_cursor;
    END CO_PAGOS;
    
    PROCEDURE MOD_PAGOS(xCorreoPaciente IN VARCHAR, xIdPago IN NUMBER) IS
    BEGIN
        UPDATE PAGOS
        SET correoPaciente = xCorreoPaciente
        WHERE idPago = xIdPago;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('El pago no ha sido encontrado en la base de datos.');
    END MOD_PAGOS;

END PA_SECRETARIO;

-- Odontologo --
CREATE OR REPLACE PACKAGE BODY PA_ODONTOLOGO IS
    PROCEDURE AD_HISTORIAS_CLINICAS(xIdPaciente IN VARCHAR, xTratamiento IN VARCHAR, xArchivoAdjunto IN VARCHAR, xDatosOdontologo IN VARCHAR, xFecha IN DATE, xIdHistoriaClinica IN NUMBER) IS
    BEGIN
        INSERT INTO HISTORIASCLINICAS (idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha, idHistoriaClinica)
        VALUES (xIdPaciente, xTratamiento, xArchivoAdjunto, xDatosOdontologo, xFecha, xIdHistoriaClinica);
        COMMIT;
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Error: La historia clinica con id ' || xIdHistoriaClinica || ' ya existe en la base de datos.');
    END AD_HISTORIAS_CLINICAS;
    
    FUNCTION CO_HISTORIAS_CLINICAS(xIdHistoriaClinica IN NUMBER) RETURN SYS_REFCURSOR IS historiasclinicas_cursor SYS_REFCURSOR;
    BEGIN
        OPEN historiasclinicas_cursor FOR
            SELECT *
            FROM HISTORIASCLINICAS
            WHERE idHistoriaClinica = xIdHistoriaClinica;
        RETURN historiasclinicas_cursor;
    END CO_HISTORIAS_CLINICAS;
    
    PROCEDURE MOD_DETALLES_HISTORIA_CLINICA(xDescripcionTratamiento IN VARCHAR, xMedicamento IN VARCHAR, xDosis IN VARCHAR, xIdDetalleH IN NUMBER) IS
    BEGIN
        UPDATE DETALLESHISTORIACLINICA
        SET descripcionTratamiento = xDescripcionTratamiento, medicamento = xMedicamento, dosis = xDosis
        WHERE idDetalleH = xIdDetalleH;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('El detalle de la historia clinica no ha sido encontrado en la base de datos.');
    END MOD_DETALLES_HISTORIA_CLINICA;

END PA_ODONTOLOGO;

-- Jefe de la Empresa --
CREATE OR REPLACE PACKAGE BODY PA_JEFE_EMPRESA IS
    PROCEDURE AD_ODONTOLOGOS(xNombre IN VARCHAR, xApellido IN VARCHAR, xEspecialidad IN VARCHAR, xCedulaOdontologo IN NUMBER, xTarjetaProfesional IN NUMBER, xIdConsultorio IN NUMBER) IS
    BEGIN
        INSERT INTO ODONTOLOGOS (nombre, apellido, especialidad, cedulaOdontologo, tarjetaProfesional, idConsultorio)
        VALUES (xNombre, xApellido, xEspecialidad, xCedulaOdontologo, xTarjetaProfesional, xIdConsultorio);
        COMMIT;
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Error: El odontologo con cedula ' || xCedulaOdontologo || ' ya existe en la base de datos.');
    END AD_ODONTOLOGOS;
    
    FUNCTION CO_ODONTOLOGOS(xCedulaOdontologo IN NUMBER) RETURN SYS_REFCURSOR IS odontologos_cursor SYS_REFCURSOR;
    BEGIN
        OPEN odontologos_cursor FOR
            SELECT *
            FROM ODONTOLOGOS
            WHERE cedulaOdontologo = xCedulaOdontologo;
        RETURN odontologos_cursor;
    END CO_ODONTOLOGOS;
    
    PROCEDURE MOD_ODONTOLOGOS(xEspecialidad IN VARCHAR, xCedulaOdontologo IN NUMBER) IS
    BEGIN
        UPDATE ODONTOLOGOS
        SET especialidad = xEspecialidad
        WHERE cedulaOdontologo = xCedulaOdontologo;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('El odontologo no ha sido encontrado en la base de datos.');
    END MOD_ODONTOLOGOS;
    
    PROCEDURE EL_ODONTOLOGOS(xCedulaOdontologo IN NUMBER) IS
    BEGIN
        DELETE FROM ODONTOLOGOS
        WHERE cedulaOdontologo = xCedulaOdontologo;
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN ROLLBACK;
        RAISE;
    END EL_ODONTOLOGOS;
    
    PROCEDURE AD_PROVEEDORES(xFecha IN DATE, xUnidadPrecio IN DECIMAL, xCantidad IN NUMBER, xNombreCliente IN VARCHAR, xIdProveedor IN NUMBER, xNombreProveedor IN VARCHAR, xIdConsultorio IN NUMBER) IS
    BEGIN
        INSERT INTO PROVEEDORES (fecha, unidadPrecio, cantidad, nombreCliente, idProveedor, nombreProveedor, idConsultorio)
        VALUES (xFecha, xUnidadPrecio, xCantidad, xNombreCliente, xIdProveedor, xNombreProveedor, xIdConsultorio);
        COMMIT;
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Error: El proveedor con id ' || xIdProveedor || ' ya existe en la base de datos.');
    END AD_PROVEEDORES;
    
    FUNCTION CO_PROVEEDORES(xIdProveedor IN NUMBER) RETURN SYS_REFCURSOR IS proveedores_cursor SYS_REFCURSOR;
    BEGIN
        OPEN proveedores_cursor FOR
            SELECT *
            FROM PROVEEDORES
            WHERE idProveedor = xIdProveedor;
        RETURN proveedores_cursor;
    END CO_PROVEEDORES;
    
    PROCEDURE MOD_PROVEEDORES(xFecha IN DATE, xUnidadPrecio IN DECIMAL, xCantidad IN NUMBER, xIdProveedor IN NUMBER) IS
    BEGIN
        UPDATE PROVEEDORES
        SET fecha = xFecha, unidadPrecio = xUnidadPrecio, cantidad = xCantidad
        WHERE idProveedor = xIdProveedor;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('El proveedor no ha sido encontrado en la base de datos.');
    END MOD_PROVEEDORES;
    
    PROCEDURE EL_PROVEEDORES(xIdProveedor IN NUMBER) IS
    BEGIN
        DELETE FROM PROVEEDORES
        WHERE idProveedor = xIdProveedor;
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN ROLLBACK;
        RAISE;
    END EL_PROVEEDORES;

END PA_JEFE_EMPRESA;