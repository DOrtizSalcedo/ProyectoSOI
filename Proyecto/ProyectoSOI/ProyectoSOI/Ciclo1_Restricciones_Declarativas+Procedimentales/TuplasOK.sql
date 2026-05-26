--TUPLASOK---
--HOJADEVIDA--

INSERT INTO HOJASDEVIDA (idHojaDeVida, habilidades, nivelEducacion, certificaciones, referencias, foto, correo, experienciaLaboral, resumenProfesional)
VALUES (1001, 'Odontología general, ortodoncia', 'Doctor en Odontología', 'Certificado en Ortodoncia Avanzada', 'Dr. Rodriguez - 3101234567', 'foto.jpg', 'jperez@email.com', '5 años en Clínica Dental Plus', 'Especialista en ortodoncia invisible');
INSERT INTO HOJASDEVIDA (idHojaDeVida, habilidades, nivelEducacion, certificaciones, referencias, foto, correo, experienciaLaboral, resumenProfesional)
VALUES (1002, 'Atención al cliente, administración', 'Técnico en administración', 'Certificado en servicio al cliente', 'Lic. Gomez - 3209876543', 'foto2.jpg', 'mgarcia@email.com', '3 años en atención al público', 'Recepcionista con experiencia en clínicas');

-------------------------------------------------------------------------------------------------------------------------------
-- validacion salario minimo para algunos departamentos --
------------------------------------------------------------------------------------------------------------------------------

--PERSONAL--
INSERT INTO PERSONAL (cedulaPersonal, departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo)
VALUES (1234567895, 'Odontología', TO_DATE('15/03/2020', 'DD/MM/YYYY'), 'Activo', 5000000, 1001, 'Odontólogo');
INSERT INTO PERSONAL (cedulaPersonal, departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo)
VALUES (9876543215, 'Administración', TO_DATE('10/06/2021', 'DD/MM/YYYY'), 'Activo', 2500000, 1002, 'Recepcionista');

-- CONSULTORIO ---
INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado) 
VALUES (1, 1, 'Activo');

-------------------------------------------------------------------------------------------------------------------------------
--La cédula y tarjeta profesional son diferentes--
------------------------------------------------------------------------------------------------------------------------------

-- ODONTOLOGOS--
INSERT INTO ODONTOLOGOS (nombre, apellido, especialidad, cedulaOdontologo, tarjetaProfesional, idConsultorio)
VALUES ('Juan', 'Pérez', 'Ortodoncia', 1234567895, 12345, 1);

-------------------------------------------------------------------------------------------------------------------------------
--La cedulaOdontologo es diferente a cedulaPaciente --
------------------------------------------------------------------------------------------------------------------------------

--PACIENTES--
INSERT INTO PACIENTES (nombre, apellido, cedulaPaciente, telefono, correo, idPaciente, cedulaOdontologo)
VALUES ('Carlos', 'Gómez', 1111111115, 3101111111, 'carlos@email.com', 'PAT00001', 1234567895);

-------------------------------------------------------------------------------------------------------------------------------
--La calificacion esta entre 1 y 10 y en este caso no se requiere comentario pero esta presente --
------------------------------------------------------------------------------------------------------------------------------

--CALIFICACIONES--

INSERT INTO CALIFICACIONES (cedulaPaciente, idCita, puntuacion, comentario, idCalificacion, aspectoConsiderar)
VALUES (1111111115, 16 , 9, 'Excelente atención', 'CAL0000001', 'Odontologo');
---------------------------------------------------------------------------------------------------------------------------------
--si la cita es en la sede principal entonces necesariamente tiene que tener motivo de consulta--
------------------------------------------------------------------------------------------------------------------------------
--CITAS--
INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente)
VALUES (TO_DATE('20/11/2023', 'DD/MM/YYYY'), TIMESTAMP '2023-11-20 09:00:00', 'Limpieza', 'Juan Pérez', 'Sede principal', 16, 1111111115);


--PAGOS--
INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio)
VALUES (16, 16, TO_DATE('20/11/2023', 'DD/MM/YYYY'), 'carlos@email.com', 1111111115, 150000, 'Limpieza dental', 123456789012345, 1001);

------------------------------------------------------------------------------------------------------------------------------
--el correo debe tener indicado el plan al que corresponde y el telefeno depende del plan--
------------------------------------------------------------------------------------------------------------------------------

--SEGUROS--
INSERT INTO SEGUROS (idSeguro, aseguradora, plann, telefonoAseguradora, correoAseguradora)
VALUES (7891, 'Sura', 'Plan premium', 6012345678, 'contacto@premium.com');

--METODOSDEPAGO--
INSERT INTO METODOSDEPAGO (tipoMetodoPago, aseguradora, idMetodoDePago, idPago, idSeguro)
VALUES ('Tarjeta credito', NULL, 1, 16, 7891); 

-------------------------------------------------------------------------------------------------------------------------------
--El paciente tiene la cita en estado completada y tiene su pago asociado--
------------------------------------------------------------------------------------------------------------------------------

-- DETALLESCITA--
INSERT INTO DETALLESCITA (idCita, idDetalleCita, estado, descripcionCita, idPago, cedulaPaciente)
VALUES (16, 1, 'Completada', 'Limpieza dental completa', 16, 1111111115);

--HISTORIASCLINICAS--
INSERT INTO HISTORIASCLINICAS (idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha, idHistoriaClinica)
VALUES ('PAT00001', 'Limpieza dental', 'historia1.pdf', 1234567895, TO_DATE('20/11/2023', 'DD/MM/YYYY'), 16);

-------------------------------------------------------------------------------------------------------------------------------
--Se especifico medicamento y tiene asignado la dosis, La fecha de evolución no es anterior a la fecha de ingreso--
------------------------------------------------------------------------------------------------------------------------------

--DETALLESHISTORIACLINICA--
INSERT INTO DETALLESHISTORIACLINICA (idTratamiento, descripcionTratamiento, idMedicamento, medicamento, dosis, evolucionPaciente, fechaEvolucion, idDetalleH, fechaIngreso, idHistoriaClinica)
VALUES (1, 'Limpieza profunda', 1, NULL, NULL, 'Paciente sin caries', TO_DATE('20/11/2023', 'DD/MM/YYYY'), 1, TO_DATE('20/11/2023', 'DD/MM/YYYY'), 16);

--PROVEEDORES--
INSERT INTO PROVEEDORES (fecha, unidadPrecio, cantidad, nombreCliente, idProveedor, nombreProveedor, idConsultorio)
VALUES (TO_DATE('10/11/2023', 'DD/MM/YYYY'), 50000.00, 5, 'Clínica Dental Plus', 1, 'Dental Supplies SA', 1);

-------------------------------------------------------------------------------------------------------------------------------
-- Validación de estado coincide con la cantidad del inventario--
------------------------------------------------------------------------------------------------------------------------------

-- INVENTARIOS--
INSERT INTO INVENTARIOS (idInventario, fechaUltimaRevision, totalInventario, ubicacion, estado, idProveedor, cedulaOdontologo)
VALUES (1, TO_DATE('18/11/2023', 'DD/MM/YYYY'), 50, 'Consultorio 1', 'Activo', 1, 1234567895);

-------------------------------------------------------------------------------------------------------------------------------
--El estado debe coincide con el stock--
------------------------------------------------------------------------------------------------------------------------------

-- PRODUCTOS--
INSERT INTO PRODUCTOS (idProducto, modeloProducto, descripcionProducto, precio, tipoProducto, instruccionUso, nombreProducto, stock, estado, idInventario)
VALUES (16, 2023, 'Brackets metálicos', 250000, 'Ortodoncia', 'Colocar según procedimiento', 'Brackets Standard', 15, 'Disponible', 1);

--INSUMOS--
INSERT INTO INSUMOS (codigo, nombreClinico, caducidad, loteFabricante, descripcion, clasificacion, idInventario)
VALUES (123456789012, 'Guantes latex', '12/2024', 20231101, 'Guantes estériles talla M', 'Desechable', 1);

--OTROSPERSONAL--
INSERT INTO OTROSPERSONAL (departamento, cargo, tipoDeContrato, cedulaPersonal, idOtrosPersonal, nombre)
VALUES ('Administración', 'Recepcionista', 'Indefinido', 9876543215, 1, 'Marta García');


--------------------------------------------------------------------------------
--INSERT PARA TUPLASNOOK---

--HOJADEVIDA--
INSERT INTO HOJASDEVIDA (idHojaDeVida, habilidades, nivelEducacion, certificaciones, referencias, foto, correo, experienciaLaboral, resumenProfesional)
VALUES (1003, 'Odontología general', 'Doctor en Odontología', 'Certificado', 'Dr. Rodriguez', 'JuanPerez.jpg', 'jperez@email.com', '5 años', 'Especialista');
INSERT INTO HOJASDEVIDA (idHojaDeVida, habilidades, nivelEducacion, certificaciones, referencias, foto, correo, experienciaLaboral, resumenProfesional)
VALUES (1004, 'Odontología general', 'Doctor en Odontología', 'Certificado', 'Dr. Rodriguez', 'mateoVillamil.jpg', 'mVillamil@email.com', '5 años', 'Especialista');

--PERSONAL--

INSERT INTO PERSONAL (cedulaPersonal, departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo)
VALUES (1234567896, 'Odontología', TO_DATE('15/03/2025', 'DD/MM/YYYY'), 'Activo', 5000000, 1003, 'Odontólogo');

-- CONSULTORIO --
INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado) 
VALUES (7, 2, 'Activo');






