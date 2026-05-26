-- SeguridadOK --
-- Caso Secretario --
-- El secretario puede añadir una cita --
CONNECT SECRETARIOS;
INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente)
VALUES (TO_DATE('2027-07-13', 'YYYY-MM-DD'), TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), 'Limpieza', 'Dr. Perez', 'Sede principal', 300, 8249752432);

-- El secretario puede consultar una cita --
CONNECT SECRETARIOS;
SELECT *
FROM CITAS

-- El secretario puede modificar una cita --
CONNECT SECRETARIOS;
UPDATE CITAS
SET sede = 'Sede principal'
WHERE idCita = 300;

-- El secretario puede eliminar una cita --
CONNECT SECRETARIOS;
DELETE FROM CITAS;

-- El secretario puede añadir un paciente --
CONNECT SECRETARIOS;
INSERT INTO PACIENTES (nombre, apellido, cedulaPaciente, telefono, correo, idPaciente, cedulaOdontologo)
VALUES ('Dante', 'Duran', 8249752432, 3842627321, 'dante.duran@email.com', 'P0000300', 1336558789);

-- El secretario puede consultar un paciente --
CONNECT SECRETARIOS;
SELECT *
FROM PACIENTES
ORDER BY cedulaPaciente ASC;

-- El secretario puede modificar un paciente --
CONNECT SECRETARIOS;
UPDATE PACIENTES
SET correo = 'dante.d1r4n@email.com'
WHERE cedulaPaciente = 8249752432;

-- El secretario puede añadir pagos --
CONNECT SECRETARIOS;
INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio)
VALUES(300, 300, TO_DATE('2027-07-13', 'YYYY-MM-DD'), 'dante.d1r4n@email.com', 8249752432, 180000, 'Limpieza', 19644224535539, 45672134567998);

-- El secretario puede consultar un pago --
CONNECT SECRETARIOS;
SELECT *
FROM PAGOS

-- El secretario puede modificar un pago --
CONNECT SECRETARIOS;
UPDATE PAGOS
SET correo = 'dante.d1r4n@email.com'
WHERE idPago = 300;

-- Caso Odontologo --
-- El odontologo puede añadir una historia clinica --
CONNECT ODONTOLOGOS;
INSERT INTO HISTORIASCLINICAS (idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha, idHistoriaClinica)
VALUES ('P0000300', 'Limpieza molar', 'tomografias.jpg', 1336558789, TO_DATE('2027-07-13', 'YYYY-MM-DD'), 300);

-- El odontologo puede consultar una historia clinica --
CONNECT ODONTOLOGOS;
SELECT *
FROM HISTORIASCLINICAS

-- El odontologo puede modificar los detalles de una historia clinica --
CONNECT ODONTOLOGOS;
UPDATE ODONTOLOGOS
SET descripcionTratamiento = 'Lmpieza bucal profunda'
WHERE idDetalleH = 15;

-- Caso Jefe de la Empresa --
-- El jefe de la empresa puede añadir un odontologo --
CONNECT JEFE_ODONTOLOGIA;
INSERT INTO ODONTOLOGOS (nombre, apellido, especialidad, cedulaOdontologo, tarjetaProfesional, idConsultorio)
VALUES ('Carlos', 'Reyes', 'Restaurador', 1987654543, 276543378, 300);

-- El jefe de la empresa puede consultar un odontologo --
CONNECT JEFE_ODONTOLOGIA;
SELECT *
FROM ODONTOLOGOS

-- El jefe de la empresa puede modificar un odontologo --
CONNECT JEFE_ODONTOLOGIA;
UPDATE ODONTOLOGOS
SET especialidad = 'Enodoncia'
WHERE cedulaOdontologo = 300;

-- El jefe de la empresa puede eliminar un odontologo --
CONNECT JEFE_ODONTOLOGIA;
DELETE FROM ODONTOLOGOS;

-- El jefe de la empresa puede añadir un proveedor --
CONNECT JEFE_ODONTOLOGIA;
INSERT INTO PROVEEDORES (fecha, unidadPrecio, cantidad, nombreCliente, idProveedor, nombreProveedor, idConsultorio)
VALUES (TO_DATE('2024-04-04', 'YYYY-MM-DD'), 63000.00, 6, 'Sistema Odontologico Integral', 5300, 'Dental Nats', 300);

-- El jefe de la empresa puede consultar un proveedor --
CONNECT JEFE_ODONTOLOGIA;
SELECT *
FROM PROVEEDORES

-- El jefe de la empresa puede modificar un proveedor --
CONNECT JEFE_ODONTOLOGIA;
UPDATE PROVEEDORES
SET cantidad = 1
WHERE idProveedor = 5300;

-- El jefe de la empresa puede eliminar un proveedor --
CONNECT JEFE_ODONTOLOGIA;
DELETE FROM PROVEEDORES;



