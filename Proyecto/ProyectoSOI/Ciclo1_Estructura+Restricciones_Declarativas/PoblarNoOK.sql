-- PoblarNoOK --
-- CRUD PACIENTE --
INSERT INTO PACIENTES (nombre, apellido, cedulaPaciente, telefono, correo, idPaciente, cedulaOdontologo) /* Se introduce NULL en un atributo no nulo */
VALUES('Carlos', 'Diaz', NULL, 3155678901, 'carlos.az@email.com', 'P0000003', 1122334455);

-- CRUD CALIFICACION --
INSERT INTO CALIFICACIONES (cedulaPaciente, idCita, puntuacion, comentario, idCalificacion, aspectoConsiderar) /* Se excede la puntuacion de la calificacion */
VALUES(1051502367, 5, 11, 'Muy buena la experiencia, decidi empezar mi tratamiento de ortodoncia', 'C005', 'Odontologo');

-- CRUD PAGO --
INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio) /* Se introduce un monto negativo */
VALUES(3, 3, TO_DATE('2023-03-10', 'YYYY-MM-DD'), 'carlos.az@email.com', 1001200001, -100000, 'Consulta de seguimiento', 345678901234567, 765432109234567);

-- CRUD METODODEPAGO --
INSERT INTO METODOSDEPAGO (tipoMetodoPago, aseguradora, idMetodoDePago, idSeguro, idPago)  /* Se introduce un caracter que no es permitido segun el check (CK_METODODEPAGO_tipoMetodoPago) */
VALUES ('Tarjeta', 'Suramericana', 011, 8375042916, 1);

-- CRUD SEGURO --
INSERT INTO SEGUROS (idSeguro, aseguradora, plann, telefonoAseguradora, correoAseguradora) /* Se introducen caracteres en vez de enteros en una columna que solo son enteros */
VALUES ('seiscientos', 'HDI', 'Plan prepagada', 3456789012, 'servicio_HDI@gmail.com');

-- CRUD CITA --
--REVISAR
INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente) /* Se viola la llave principal idCita */
VALUES (TO_DATE('2023-05-04', 'YYYY-MM-DD'), TO_TIMESTAMP('16:30:00', 'HH24:MI:SS'), 'Consulta general', 'Dr. Diaz', 'Sede sur', 16, 1053323784);

INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente)
VALUES (TO_DATE('2023-10-11', 'YYYY-MM-DD'), TO_TIMESTAMP('18:30:00', 'HH24:MI:SS'), 'Control de carillas', 'Dr. Diaz', 'Sede norte', 16, 1053323784);

-- CRUD DETALLECITA --
--REVISAR
INSERT INTO DETALLESCITA (idCita, idDetalleCita, estado, descripcionCita, idPago, cedulaPaciente) /* Se insertan el entero como caracter y no como entero */
VALUES (16, 808, 'Pendiente', 'Limpieza dental, se realiza remocion de manchas', '8', 1051502554);

-- CRUD HISTORIACLINICA --
INSERT INTO HISTORIASCLINICAS (idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha, idHistoriaClinica) /* Se excedeen los enteros en datosOdontologo */
VALUES ('P0000016', 'Diseño de sonrisa', 'tomografias.jpg', 18676554245644331, TO_DATE('2023-04-23', 'YYYY-MM-DD'), 16);

-- CRUD DETALLEHISTORIACLINICA --
--REVISAR
INSERT INTO DETALLESHISTORIACLINICA (idTratamiento, descripcionTratamiento, idMedicamento, medicamento, dosis, evolucionPaciente, fechaEvolucion, idDetalleH, fechaIngreso, idHistoriaClinica) /* Se insertan enteros en vez de caracteres */
VALUES (7, 3866543, 107, 'Diclofenaco', '50mg cada 12 horas', 'Postoperatorio sin complicaciones', TO_DATE('2023-07-23', 'YYYY-MM-DD'), 1016, TO_DATE('2023-07-22', 'YYYY-MM-DD'), 7);

-- CRUD ODONTOLOGO --
INSERT INTO ODONTOLOGOS (nombre, apellido, especialidad, cedulaOdontologo, tarjetaProfesional, idConsultorio) /* Se inserta un NULL en una columna no nula */
VALUES ('Camilo', 'Trujillo', 'Endodoncia', NULL, 754428613, 115);

-- CRUD CONSULTORIO --
INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado) /* Solo se permite la capacidad de 1 o 2 personas en un consultorio */
VALUES (109, 3, 'Mantenimiento');

-- CRUD PERSONAL --
INSERT INTO PERSONAL (departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo, cedulaPersonal) /* Se inserta un caracter en vez de un entero */
VALUES ('Limpieza', TO_DATE('2021-02-10', 'YYYY-MM-DD'), 'Activo', 'diesiocho', 'HV-LIM-003', 'Aseadora', 1344556677);

-- CRUD OTROSPERSONAL --
INSERT INTO OTROSPERSONAL (departamento, cargo, tipoDeContrato, cedulaPersonal, idOtrosPersonal, nombre) /* No se cumple que tenga los valores definidos en el check */
VALUES ('Compras', 'Auxiliar de Compras', 'Echado', 1000000005, 1005, 'Sofía Ramírez');

-- CRUD HOJADEVIDA --
INSERT INTO HOJASDEVIDA(habilidades, nivelEducacion, certificaciones, referencias, foto, correo, idHojaDeVida, experienciaLaboral, resumenProfesional) /* Se exceden los enteros permitidos */
VALUES ('Soporte técnico, atención al cliente', 'Técnico en Sistemas', 'Certificación en Soporte Técnico', 'Ing. Luis Gómez - Empresa XYZ', 'laura_gomez.jpg', 'laura.gomez@empresa.com', 18987654326756987654, '2 años en soporte técnico', 'Soporte Técnico con experiencia en resolución de problemas y asistencia a usuarios.');

-- CRUD PRODUCTO --
INSERT INTO PRODUCTOS (idProducto, modeloProducto, descripcionProducto, precio, tipoProducto, instruccionUso, nombreProducto, stock, estado, idInventario) /* Se inserta un valor negativo */
VALUES (3, 2022005, 'Juego de fresas', 125000, 'Equipos', 'Esterilizar antes de cada uso, descartar si están romas', 'Juego Fresas Diamantadas', -15, 'Disponible', 103);

-- CRUD INVENTARIO --
INSERT INTO INVENTARIOS (idInventario, fechaUltimaRevision, totalInventario, ubicacion, estado, idProveedor, cedulaOdontologo) /* Se inserta un valor NULL en una columna no nula */
VALUES (107, TO_DATE('2023-10-21', 'YYYY-MM-DD'), 150, 'Bodega Auxiliar', 'Activo', 5007, NULL);

-- CRUD PROVEEDOR --
INSERT INTO PROVEEDORES (fecha, unidadPrecio, cantidad, nombreCliente, idProveedor, nombreProveedor, idConsultorio) /* Se excede la cantidad */
VALUES (TO_DATE('2023-01-15', 'YYYY-MM-DD'), 45000.00, 10, 'Sistema Odontologico Integral', 5001, 'DentalCorp Colombia', 101);

-- CRUD INSUMO --
INSERT INTO INSUMOS (codigo, nombreClinico, caducidad, loteFabricante, descripcion, clasificacion, idInventario) /* Se inserta un valor nulo en una columna no nula */
VALUES (700007000102, 'Cemento fosfato de zinc', '2025-06-30', 231305, 'Cemento de fijación para prótesis y coronas', 'Material restaurador', NULL);