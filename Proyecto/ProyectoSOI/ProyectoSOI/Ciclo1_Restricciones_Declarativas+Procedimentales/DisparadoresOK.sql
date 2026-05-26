-- DisparadoresOK --
INSERT INTO HOJASDEVIDA (idHojaDeVida, habilidades, nivelEducacion, certificaciones, referencias, foto, correo, experienciaLaboral, resumenProfesional)
VALUES (70, 'Gestión odontológica', 'Doctorado en Odontología', 'Certificación en Ortodoncia', 'Clínica Dental Sonrisas', 'perfil1.jpg', 'dr.smith@email.com', '15 años de experiencia', 'Especialista en ortodoncia');

INSERT INTO HOJASDEVIDA (idHojaDeVida, habilidades, nivelEducacion, certificaciones, referencias, foto, correo, experienciaLaboral, resumenProfesional)
VALUES (71, 'Endodoncia avanzada', 'Especialización en Endodoncia', 'Certificación en Microendodoncia', 'Hospital Dental Central', 'perfil2.jpg', 'dra.johnson@email.com', '10 años de experiencia', 'Endodoncista certificada');

INSERT INTO PERSONAL (cedulaPersonal, departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo)
VALUES (1230984464, 'Odontología', TO_DATE('2020-01-15', 'YYYY-MM-DD'), 'Activo', 8000000, 70, 'Odontólogo Principal');

INSERT INTO PERSONAL (cedulaPersonal, departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo)
VALUES (2345678901, 'Odontología', TO_DATE('2018-05-20', 'YYYY-MM-DD'), 'Activo', 7500000, 71, 'Odontóloga Especialista');

INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado)
VALUES (122, 2, 'Activo');

INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado)
VALUES (121, 1, 'Activo');

INSERT INTO ODONTOLOGOS (cedulaOdontologo, nombre, apellido, especialidad, tarjetaProfesional, idConsultorio)
VALUES (1230984464, 'Robert', 'Smith', 'Ortodoncia', 1065217991, 121);

INSERT INTO ODONTOLOGOS (cedulaOdontologo, nombre, apellido, especialidad, tarjetaProfesional, idConsultorio)
VALUES (2345678901, 'Laura', 'Johnson', 'Endodoncia', 4216892456, 122);

INSERT INTO PACIENTES (idPaciente, nombre, apellido, cedulaPaciente, telefono, correo, cedulaOdontologo)
VALUES ('P000045', 'María', 'Gómez', 1001234567, 3101234567, 'maria.gomez@email.com', 1230984464);

INSERT INTO PACIENTES (idPaciente, nombre, apellido, cedulaPaciente, telefono, correo, cedulaOdontologo)
VALUES ('P000032', 'Carlos', 'Rodríguez', 2002345678, 3202345678, 'carlos.rod@email.com', 2345678901);

INSERT INTO SEGUROS (idSeguro, aseguradora, plann, telefonoAseguradora, correoAseguradora)
VALUES (1001, 'Seguros DentalPlus', 'Plan premium', '6012345678', 'contacto@premium.com');

INSERT INTO SEGUROS (idSeguro, aseguradora, plann, telefonoAseguradora, correoAseguradora)
VALUES (1002, 'Salud Dental Segura', 'Plan basico', '6023456789', 'info@basico.com');

INSERT INTO CITAS (idCita, fecha, hora, motivoConsulta, odontologo, sede, cedulaPaciente)
VALUES (19, TO_DATE('2023-11-15', 'YYYY-MM-DD'), TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), 'Consulta inicial', 'Dr. Smith', 'Sede Norte', 1001234567);

INSERT INTO CITAS (idCita, fecha, hora, motivoConsulta, odontologo, sede, cedulaPaciente)
VALUES (20, TO_DATE('2023-11-16', 'YYYY-MM-DD'), TO_TIMESTAMP('14:30:00', 'HH24:MI:SS'), 'Endodoncia', 'Dra. Johnson', 'Sede Centro', 2002345678);

INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio)
VALUES (19, 1, TO_DATE('2023-11-15', 'YYYY-MM-DD'), 'maria.gomez@email.com', 1001234567, 120000, 'Consulta inicial', 1234567800, 0087654321);

INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio)
VALUES (20, 2, TO_DATE('2023-11-16', 'YYYY-MM-DD'), 'carlos.rod@email.com', 2002345678, 250000, 'Endodoncia', 234567890000, 000098765432);

INSERT INTO METODOSDEPAGO (idMetodoDePago, tipoMetodoPago, aseguradora, idSeguro, idPago)
VALUES (19, 'Tarjeta credito', 'Seguros DentalPlus', 1001, 19);

INSERT INTO METODOSDEPAGO (idMetodoDePago, tipoMetodoPago, aseguradora, idSeguro, idPago)
VALUES (20, 'Efectivo', 'Panamericana', 1002, 20);

INSERT INTO CALIFICACIONES (idCalificacion, cedulaPaciente, idCita, puntuacion, comentario, aspectoConsiderar)
VALUES (19, 1001234567, 19, 9, 'Excelente atención', 'Odontologo');

INSERT INTO CALIFICACIONES (idCalificacion, cedulaPaciente, idCita, puntuacion, comentario, aspectoConsiderar)
VALUES (20, 2002345678, 20, 10, 'Trato excepcional', 'Odontologo');

INSERT INTO HISTORIASCLINICAS (idHistoriaClinica, idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha)
VALUES (19, 'P000045', 'Ortodoncia inicial', 'radiografia1.jpg', 1234567890, TO_DATE('2023-11-15', 'YYYY-MM-DD'));

INSERT INTO HISTORIASCLINICAS (idHistoriaClinica, idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha)
VALUES (20, 'P000032', 'Endodoncia molar', 'radiografia2.jpg', 2345678901, TO_DATE('2023-11-16', 'YYYY-MM-DD'));

INSERT INTO DETALLESCITA (idDetalleCita, idCita, estado, descripcionCita, idPago, cedulaPaciente)
VALUES (19, 19, 'Completada', 'Consulta y diagnóstico inicial', 19, 1001234567);

INSERT INTO DETALLESCITA (idDetalleCita, idCita, estado, descripcionCita, idPago, cedulaPaciente)
VALUES (20, 20, 'Completada', 'Endodoncia en molar inferior derecho', 20, 2002345678);
--
INSERT INTO DETALLESHISTORIACLINICA (idDetalleH, idTratamiento, descripcionTratamiento, idMedicamento, medicamento, dosis, evolucionPaciente, fechaEvolucion, fechaIngreso, idHistoriaClinica)
VALUES (19, 19, 'Evaluación para ortodoncia', 101, 'Ibuprofeno', '400mg cada 8 horas', 'Paciente con apiñamiento severo', TO_DATE('2023-11-15', 'YYYY-MM-DD'), TO_DATE('2023-11-15', 'YYYY-MM-DD'), 19);

INSERT INTO DETALLESHISTORIACLINICA (idDetalleH, idTratamiento, descripcionTratamiento, idMedicamento, medicamento, dosis, evolucionPaciente, fechaEvolucion, fechaIngreso, idHistoriaClinica)
VALUES (20, 20, 'Endodoncia en molar 36', 102, 'Amoxicilina', '500mg cada 12 horas', 'Procedimiento exitoso, sin complicaciones', TO_DATE('2023-11-16', 'YYYY-MM-DD'), TO_DATE('2023-11-16', 'YYYY-MM-DD'), 20);

INSERT INTO PROVEEDORES (fecha, unidadPrecio, cantidad, nombreCliente, idProveedor, nombreProveedor, idConsultorio)
VALUES (TO_DATE('2023-01-15', 'YYYY-MM-DD'), 45000.00, 1, 'Sistema Odontologico Integral', 9001, 'Dental Colombia', 121);

INSERT INTO INVENTARIOS (idInventario, fechaUltimaRevision, totalInventario, ubicacion, estado, idProveedor, cedulaOdontologo) 
VALUES (121, TO_DATE('2023-10-15', 'YYYY-MM-DD'), 50, 'Consultorio 1', 'Activo', 9001, 1230984464);

INSERT INTO PRODUCTOS (idProducto, modeloProducto, descripcionProducto, precio, tipoProducto, instruccionUso, nombreProducto, stock, estado, idInventario)
VALUES (19, 2023001, 'Composite A2', 45000, 'Ortodoncia', 'Usar con adhesivo dental, fotopolimerizar 20 segundos', 'Composite Estetico A2', 50, 'Disponible', 121);

INSERT INTO INSUMOS (codigo, nombreClinico, caducidad, loteFabricante, descripcion, clasificacion, idInventario)
VALUES (1000012322, 'Composite dental A2', '2025-12-31', 230501, 'Resina compuesta para restauraciones esteticas en tono A2', 'Consumible', 121);

INSERT INTO OTROSPERSONAL (departamento, cargo, tipoDeContrato, cedulaPersonal, idOtrosPersonal, nombre)
VALUES ('Recursos Humanos', 'Analista de RH', 'Fijo', 2345678901, 10020, 'Laura Johnson');

