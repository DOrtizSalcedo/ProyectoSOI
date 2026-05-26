-- DisparadoresNoOK --
-- CRUD PACIENTES: Ingresar un correo e id si los campos son NULL --
INSERT INTO PACIENTES (idPaciente, nombre, apellido, cedulaPaciente, telefono, correo, cedulaOdontologo)
VALUES (NULL, 'María', 'Gómez', 100123777, 31012340132, NULL, 1230984464);

-- CRUD CALIFICACIONES: Ingresar el id de la cita y calificacion si los campos son NULL --
INSERT INTO CALIFICACIONES (cedulaPaciente, idCita, puntuacion, comentario, idCalificacion, aspectoConsiderar) 
VALUES(100123777, NULL, 7, 'Me gusto la atencion', NULL, 'Instalaciones');

-- CRUD CITAS: Ingresar una fecha y una sede si estas son NULL --
INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente)
VALUES (NULL, TO_TIMESTAMP('12:30:00', 'HH24:MI:SS'), 'Consulta general', 'Dra. Salcedo', NULL, 701, 100123777);

-- CRUD PAGOS: Agregar un correo, un numero de factura electronica y numero de factura consultorio si el campo es NULL --
INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio)
VALUES(701, 701, TO_DATE('2024-03-10', 'YYYY-MM-DD'), NULL, 100123777, 100000, 'Limpieza', NULL, NULL);

-- CRUD SEGURO: Agregar un id del seguro si el campo es NULL --
INSERT INTO SEGUROS (idSeguro, aseguradora, plann, telefonoAseguradora, correoAseguradora)
VALUES (NULL, 'HDI', 'Plan basico', 3456789012, 'servicio_HDI@basico.com');

-- CRUD DETALLESCITA: Ingresa un id si el campo es NULL --
INSERT INTO DETALLESCITA (idCita, idDetalleCita, estado, descripcionCita, idPago, cedulaPaciente)
VALUES (701, NULL, 'Pendiente', 'Consulta general', 701, 100123777);

-- CRUD CONSULTORIOS: el consultorio tiene 3 personas --
INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado)
VALUES (117, 3, 'Inactivo');

-- CRUD HOJASDEVIDA: Agrega un id de hoja de vida si el campo es NULL --
INSERT INTO HOJASDEVIDA (habilidades, nivelEducacion, certificaciones, referencias, foto, correo, idHojaDeVida, experienciaLaboral, resumenProfesional)
VALUES ('Normatividad, control de calidad', 'Licenciado en control de calidad', 'Certificación en Revision de mala calidad', 'Empresa de calidad SYS', 'juan_lopez.jpg', 'juan.l0pez@empresa.com', NULL, '10 años como especialista en revision de calidad', 'Especialista en revision de mala calidad');

-- CRUD PROVEEDORES: Inserta un id del proveedor si el campo es NULL (ES NECESARIA LA TABLA CONSULTORIOS PARA PODER REALIZAR EL TRIGGER!!!)--
INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado)
VALUES (120, 1, 'Activo');
INSERT INTO PROVEEDORES (fecha, unidadPrecio, cantidad, nombreCliente, idProveedor, nombreProveedor, idConsultorio)
VALUES (TO_DATE('2023-03-03', 'YYYY-MM-DD'), 80000.00, 3, 'Sistema Odontologico Integral', NULL, 'Dentaltastic', 120);

-- CRUD INVENTARIOS: Ingresa la fecha del sistema si el campo es NULL (ES NECESARIA LA TABLA PRODUCTOS PARA PODER REALIZAR EL TRIGGER!!!) --
INSERT INTO INVENTARIOS (idInventario, fechaUltimaRevision, totalInventario, ubicacion, estado, idProveedor, cedulaOdontologo) 
VALUES (120, NULL, 0, 'Bodega', 'Inactivo', 5020, 1123978654);
INSERT INTO PRODUCTOS (idProducto, modeloProducto, descripcionProducto, precio, tipoProducto, instruccionUso, nombreProducto, stock, estado, idInventario)
VALUES (20, 5053341, 'Composite A2', 45000, 'Ortodoncia', 'Usar con adhesivo dental, fotopolimerizar 20 segundos', 'Composite Estetico A2', 0, 'Descontinuado', 120);