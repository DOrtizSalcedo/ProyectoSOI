--TuplasNoOk--

-- TuplaNoOK 2: Salario por debajo del mínimo para odontología
INSERT INTO PERSONAL (cedulaPersonal, departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo)
VALUES (1234567897, 'Odontología', TO_DATE('15/03/2020', 'DD/MM/YYYY'), 'Activo', 1000000, 1004, 'Odontólogo');

-- ODONTÓLOGOS--

-- TuplaNoOK: Cédula y tarjeta profesional iguales
INSERT INTO ODONTOLOGOS (nombre, apellido, especialidad, cedulaOdontologo, tarjetaProfesional, idConsultorio)
VALUES ('Pedro', 'Gómez', 'Endodoncia', 5555555555, 5555555555, 7);

--PACIENTES --

-- TuplaNoOK: Paciente con misma cédula que odontólogo existente
INSERT INTO PACIENTES (nombre, apellido, cedulaPaciente, telefono, correo, idPaciente, cedulaOdontologo)
VALUES ('Ana', 'López', 3112325430, 3102222222, 'ana@email.com', 'PAT00002', 3112325430);

--CALIFICACIONES --

-- TuplaNoOK 3: Puntuación <3 sin comentario
INSERT INTO CALIFICACIONES (cedulaPaciente, idCita, puntuacion, comentario, idCalificacion, aspectoConsiderar)
VALUES (3112325430, 1, 2, NULL, 'CAL0000004', 'Odontologo');

--CITAS--

-- TuplaNoOK: Cita en misma fecha y hora para mismo odontólogo
INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente)
VALUES (TO_DATE('20/11/2023', 'DD/MM/YYYY'), TIMESTAMP '2023-11-20 09:00:00', 'Consulta', 'Juan Pérez', 'Sede Norte', 17, 1111111115);


--SEGUROS--

-- TuplaNoOK: Correo sin indicar plan correspondiente
INSERT INTO SEGUROS (idSeguro, aseguradora, plann, telefonoAseguradora, correoAseguradora)
VALUES (2, 'Bolivar', 'Plan premium', 6012345678, 'contacto@email.com');

--DETALLESHISTORIACLINICA--

-- TuplaNoOK 1: Fecha de evolución anterior a fecha de ingreso
INSERT INTO DETALLESHISTORIACLINICA (idTratamiento, descripcionTratamiento, idMedicamento, medicamento, dosis, evolucionPaciente, fechaEvolucion, idDetalleH, fechaIngreso, idHistoriaClinica)
VALUES (2, 'Extracción', 2, 'Anestesia', '1cc', 'Paciente estable', TO_DATE('19/11/2023', 'DD/MM/YYYY'), 2, TO_DATE('20/11/2023', 'DD/MM/YYYY'), 1);

-- TuplaNoOK 2: Medicamento sin dosis especificada
INSERT INTO DETALLESHISTORIACLINICA (idTratamiento, descripcionTratamiento, idMedicamento, medicamento, dosis, evolucionPaciente, fechaEvolucion, idDetalleH, fechaIngreso, idHistoriaClinica)
VALUES (3, 'Extracción', 3, 'Anestesia', NULL, 'Paciente estable', TO_DATE('21/11/2023', 'DD/MM/YYYY'), 3, TO_DATE('20/11/2023', 'DD/MM/YYYY'), 1);

--INVENTARIOS--
--TuplaNoOK: Estado 'Inactivo' con totalInventario mayor a 0
INSERT INTO INVENTARIOS (idInventario, fechaUltimaRevision, totalInventario, ubicacion, estado, idProveedor, cedulaOdontologo)
VALUES (2, TO_DATE('18/12/2025', 'DD/MM/YYYY'), 50, 'Consultorio 1', 'Inactivo', 1, 1234567895);
--PRODUCTOS--

-- TuplaNoOK: Estado 'Disponible' con stock 0
INSERT INTO PRODUCTOS (idProducto, modeloProducto, descripcionProducto, precio, tipoProducto, instruccionUso, nombreProducto, stock, estado, idInventario)
VALUES (17, 2023, 'Brackets cerámicos', 300000, 'Ortodoncia', 'Colocar según procedimiento', 'Brackets Premium', 0, 'Disponible', 1);


