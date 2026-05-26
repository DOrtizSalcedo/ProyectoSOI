-- Pruebas --
-- Historia 1 --
-- La historia clinica de Emilce --
-- Emilce es una paciente quien decidio ir a la odontologia "Sistema Odontologico Integral" debido a un dolor molar. 
-- "Me duele demasiado la boca", le dijo a su madre mientras llegaban a la odontologia. 
-- Emilce y su madre llegan a la odontologia para solucionar el dolor pero ellas no estaban registradas en la odontologia, saludan al secretario y el les pide que se deben registrar 

-- Instrucción SQL --
INSERT INTO PACIENTES (nombre, apellido, cedulaPaciente, telefono, correo, idPaciente, cedulaOdontologo)
VALUES ('Emilce', 'Villamizar', 52620943, 3775324215, 'emi.villamizar@email.com', 'P0000301', 1987654321);

-- El sistema responde: "¡Paciente registrado con éxito!"
-- Adolorida, le pide al secretario que si lo pueden atender lo mas rapido posible. A lo que el les da una cita con el odontologo Carlos Martinez --

-- Instrucción SQL con error --
INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente)
VALUES (TO_DATE('2025-05-19', 'YYYY-MM-DD'), TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), NULL, 'Dr. Martinez', 'Sede principal', 301, 52620943);

-- El secretario se preocupa, ya que hubo un error en la base de datos: "¡Qué tonto, no puse el motivo de consulta del paciente!"

-- Instrucción SQL corregida --
INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita, cedulaPaciente)
VALUES (TO_DATE('2025-05-19', 'YYYY-MM-DD'), TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Revision', 'Dr. Martinez', 'Sede principal', 301, 52620943);

-- El secretario les dice que ya pueden revisar el detalle de la cita y que no olviden pagar, por lo que la madre de Emilce paga mientras que ella va con el Doctor Martinez

-- Instrucción SQL completa
INSERT INTO DETALLESCITA (idCita, idDetalleCita, estado, descripcionCita, idPago, cedulaPaciente)
VALUES (301, 13011, 'Activo', 'Revisión dental, realizar extraccion molar', 301, 52620943);
INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio)
VALUES (301, 301,TO_DATE('2025-05-19', 'YYYY-MM-DD'), 'emi.villamizar@email.com', 52620943, 60000, 'Extraccion molar', 101353566321742, 876543210123087);

-- La madre de Emilce dice: "Pagare con tarjeta debito, sumerce"

-- Instrucción SQL completa
INSERT INTO METODOSDEPAGO (tipoMetodoPago, aseguradora, idMetodoDePago, idSeguro, idPago) 
VALUES ('Tarjeta debito', 'Suramericana', 301, 8375042123, 301);

-- El secretario le pide confirmar el seguro de su hija --

-- Instrucción SQL completa --
INSERT INTO SEGUROS (idSeguro, aseguradora, plann, telefonoAseguradora, correoAseguradora)
VALUES (8375042123, 'Suramericana', 'Plan premium', 1234567890, 'contacto_Suramericana@premium.com');

-- Luego de que la madre de Emilce haya pagado, va al consultorio para acompañar a su hija, sin embargo, sin embargo, el secretario olvida que solo se admiten 2 personas por consultorio --
-- Instrucción SQL con error
INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado)
VALUES (301, 3, 'Activo');

-- Por lo que el secretario abre la puerta del doctor para interrumpir la conversacion y le dice a la madre de Emilce "sumerce lo siento pero solo se admiten 2 personas por consultorio ya que se da cuenta que se dispara un trigger --
-- RAISE_APPLICATION_ERROR(-20011, 'El consultorio no debe de tener mas de 2 personas');
-- Es asi que la madre le dice toda la situacion al doctor lo mas rapido posible y se va del consultorio. Por lo que el secretario corrige en el detalle de la cita que ahora hay 2 personas -- 

-- Instrucción SQL corregida --
INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado)
VALUES (301, 2, 'Activo');

-- El doctor Martinez atiende a Emilce para poder quitar la muela de su boca y solucionar el problema dental y le dice a Emilce: "Emilce, dime si te has cepillado todo los dias, solo quiero escuchar la verdad"
-- A lo que Emilce le responde: "No señor, apenas me los baño un dia si es que tengo tiempo"; por lo que el doctor Martinez llena la historia clinica ya que es la primera vez que viene Emilce viene a la odontologia
-- Luego de haber extraido la muela de la paciente, el doctor Martinez inserta la historia clinica, tomando distintos tratamientos y unas tomografias que el necesita para entender bien el caso --

-- Instrucción SQL con error --
INSERT INTO HISTORIASCLINICAS (idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha, idHistoriaClinica)
VALUES ('P0000301', 'Extraccion', 'tomografias.py', 1987654321, TO_DATE('2025-05-19', 'YYYY-MM-DD'), 301);

-- El doctor se da cuenta que hubo un error al querer insertar la historia clinica de Emilce
-- Doctor Martinez: "Caramba, hubo un error en el formato del archivo, espera corrijo, no demoro, Emilce"
-- Instrucción SQL completo --
INSERT INTO HISTORIASCLINICAS (idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha, idHistoriaClinica)
VALUES ('P0000301', 'Extraccion', 'tomografias.jpg', 1987654321, TO_DATE('2025-05-19', 'YYYY-MM-DD'), 301);

-- Dice el doctor Martinez: "Listo, ahora te voy a detallar en tu historia clinica que debes tomar para calmar la extraccion de la muela"
-- Instrucción SQL completo --
INSERT INTO DETALLESHISTORIACLINICA (idTratamiento, descripcionTratamiento, idMedicamento, medicamento, dosis, evolucionPaciente, fechaEvolucion, idDetalleH, fechaIngreso, idHistoriaClinica)
VALUES (301, 'Extraccion molar 36', 301, 'Naproxeno', '50mg cada 8 horas', 'Paciente responde bien al tratamiento, sin molestias', TO_DATE('2025-05-19', 'YYYY-MM-DD'), 1301, TO_DATE('2025-05-19', 'YYYY-MM-DD'), 301);

-- "Muchas gracias" dice Emilce, aunque adolorida de la extraccion, prefiere eso a estar con el dolor a lo que procede a calificar la cita con el doctor Martinez --
-- Instrucción SQL con error --
INSERT INTO CALIFICACIONES (cedulaPaciente, idCita, puntuacion, comentario, idCalificacion, aspectoConsiderar) 
VALUES(52620943, 301, 900, 'Atención fue muy buena, senti que me dio soluciones a lo que necesitaba', 'C301', 'Servicio');

-- Sin embargo el sistema le arroja un error donde excede la puntuacion de la calificacion y dice Emilce "¿Qué paso?, no se insertó?, lo volveré a intentar"
-- Instrucción SQL corregida --
INSERT INTO CALIFICACIONES (cedulaPaciente, idCita, puntuacion, comentario, idCalificacion, aspectoConsiderar) 
VALUES(52620943, 301, 9, 'Atención fue muy buena, senti que me dio soluciones a lo que necesitaba', 'C301', 'Servicio');

-- Lo hace nuevamente y ¡El sistema adiciona la calificación con éxito! --

-- Historia 2 --
-- El trabajo de Jhonathan --
-- Jhonathan es un odontologo recién salido de la unversidad quien decidió trabajar en la odontología "Sistema Odontológico Integral" para reforzar su experiencia profesional
-- "Espero que me vaya bien, aunque tengo miedo de que no me acepten" dijo Jhonathan entusiasmado pero con miedo del futuro mientras entraba al consultorio
-- "Hola, vengo a por la vacante de odontologo" dice Jhonathan. "Deje su hoja de vida aquí y lo llamaremos luego" le dice la secretaria a Jhonathan. "Gracias" responde Jhonathan
-- Al día siguiente, llama el jefe de la empresa a Jhonathan: "Jhonathan, me convenció su hoja de vida, queda contratado". "¡Que suerte!" grita de la emoción Jhonathan a lo que el jefe de la empresa debe insertarlo en la base de datos

-- Instrucción SQL completo --
INSERT INTO HOJASDEVIDA (habilidades, nivelEducacion, certificaciones, referencias, foto, correo, idHojaDeVida, experienciaLaboral, resumenProfesional)
VALUES ('Ortodoncia avanzada, Cirugía oral', 'Especialización en Ortodoncia', 'Certificado en Ortodoncia Lingual', 'Dr. Carlos Martínez - Universidad Santo Tomas', 'jhonathan_guerrero.jpg', 'jhonathan@clinica.com', 302, 'Ninguna', 'Especialista en ortodoncia con amplia experiencia en tratamientos para adolescentes');

-- El jefe de la empresa ahora intenta dejarlo en el personal pero comete un fallo

-- Instrucción SQL con error --
INSERT INTO PERSONAL (departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo, cedulaPersonal)
VALUES ('Odontología', TO_DATE('2025-06-15', 'YYYY-MM-DD'), 'estadoactivo', 2500000, 302, 'Cirujano Oral', 1446526744);

INSERT INTO ODONTOLOGOS (nombre, apellido, especialidad, cedulaOdontologo, tarjetaProfesional, idConsultorio)
VALUES ('Jhonathan', 'Rodriguez', 'Cirujano', 1446526744, 987645321, 302);

-- "Caray, me quedó incorrecto el estado, a insertar de nuevo sera.." dice el jefe de la empresa

-- Instrucción SQL corregido --
INSERT INTO PERSONAL (departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo, cedulaPersonal)
VALUES ('Odontología', TO_DATE('2025-06-15', 'YYYY-MM-DD'), 'Activo', 2500000, 302, 'Cirujano Oral', 1446526744);

-- "Ahora le daré la autorización para realizar historias clinicas" dice el jefe de la empresa

-- Instrucción SQL completo --
CREATE ROLE JHONATHAN;
GRANT EXECUTE PA_ODONTOLOGO;
TO JHONATHAN;

CREATE USER JHONATHAN
IDENTIFIED BY "OdonTologo1446526744!"
DEFAULT TABLESPACE users
TEMPORARY TABLESPACE temp
PROFILE DEFAULT;
GRANT CREATE SESSION TO JHONATHAN;
GRANT ODONTOLOGO TO JHONATHAN;

-- "Jhonathan, tu consultoria será el 302, tenlo en cuenta, ok?" le dice el jefe de la empresa a Jhonathan. "Si señor, muchísimas gracias por aceptarme" dijo Jhonathan entusiasmado
INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado)
VALUES (302, 1, 'Inactivo');

-- "Haré que DentalDist Colombius te lleve productos el día de mañana, Jhonathan" dice el jefe de la empresa
-- Instrucción SQL completo --
INSERT INTO PROVEEDORES (fecha, unidadPrecio, cantidad, nombreCliente, idProveedor, nombreProveedor, idConsultorio)
VALUES (TO_DATE('2025-06-16', 'YYYY-MM-DD'), 35000.00, 8, 'Sistema Odontologico Integral', 5302, 'DentalDist Colombius', 302);

-- Al día siguiente, Jhonathan llega a su consultorio e intentar iniciar sesión
CONNECT JHONATHAN;

-- Jhonathan había recordado que un proveedor le llevará unos productos a su consultorio, por lo que decide ver quién era porque se olvidó de la empresa --
SELECT *
FROM PROVEEDORES
WHERE idConsultorio = 302;

-- A lo que Jhonathan trata de insertar el inventario de su consultorio al ver que no hay muchos productos alrededor

-- Instrucción SQL completo --
INSERT INTO INVENTARIOS (idInventario, fechaUltimaRevision, totalInventario, ubicacion, estado, idProveedor, cedulaOdontologo) 
VALUES (302, TO_DATE('2025-05-03', 'YYYY-MM-DD'), 13, 'Consultorio 1', 'Activo', 5302, 1446526744);

-- Jhonathan sabe que todos los días debe ver qué productos hay en el inventario y por qué empresa trae estos productos

-- Instrucción SQL con error --
INSERT INTO PRODUCTOS (idProducto, modeloProducto, descripcionProducto, precio, tipoProducto, instruccionUso, nombreProducto, stock, estado, idInventario)
VALUES (302, 2023452, 'Composite A43', 70000, 'Ortodoncia', 'Utilizar cuídadosamente, no hacer demasiada fuerza', 'Composite Estetico A43', -10, 'Disponible', 302);

-- Jhonathan ve que hay un error en el stock a lo que debe volverlo a insertar: "Carajo, debo arreglar esto antes de que haya algun error"
INSERT INTO PRODUCTOS (idProducto, modeloProducto, descripcionProducto, precio, tipoProducto, instruccionUso, nombreProducto, stock, estado, idInventario)
VALUES (302, 2023452, 'Composite A43', 70000, 'Ortodoncia', 'Utilizar cuídadosamente, no hacer demasiada fuerza', 'Composite Estetico A43', 10, 'Disponible', 302);

-- El sistema inserta correctamente los productos
-- "Uff estoy listo para comenzar mi trabajo" dice Jhonatan --