--ACCIONES OK---

--1 accion-------------------------------------------------------------------------------------------------

-- Verificar el paciente existente
SELECT * FROM PACIENTES WHERE cedulaPaciente = '1234567890';

-- Eliminar el odontólogo
DELETE FROM ODONTOLOGOS WHERE cedulaOdontologo = '1336558789';

-- Confirmar que cedulaOdontologo se estableció como NULL
SELECT * FROM PACIENTES WHERE cedulaPaciente = '1234567890';


--2 acc----------------------------------------------------------------------------------------------------

-- Verificar datos existentes
SELECT * FROM CALIFICACIONES WHERE cedulaPaciente = 1001200001;

-- Eliminar paciente (debe eliminar automáticamente sus calificaciones)
DELETE FROM PACIENTES WHERE cedulaPaciente = 1001200001;

-- Confirmar eliminación en cascada
SELECT * FROM CALIFICACIONES WHERE cedulaPaciente = 1001200001;
--3 acc-----------------------------------------------------------------------------------------------------

-- Verifica que existe el pago asociado a la cita
SELECT * FROM PAGOS WHERE idCita = 1;
-- Elimina la cita
DELETE FROM CITAS WHERE idCita = 1;
-- Verifica que idCita en PAGOS se haya establecido como NULL
SELECT * FROM PAGOS WHERE idPago = 1;

--4 acc-------------------------------------------------------------------------------------------------------
-- Verificar el pago existente
SELECT * FROM PAGOS WHERE cedulaPaciente = '1053328354';

-- Eliminar el paciente
DELETE FROM PACIENTES WHERE cedulaPaciente = '1053328354';

-- Confirmar que cedulaPaciente se estableció como NULL
SELECT * FROM PAGOS WHERE idPago = 4;


-- 5 acc--------------------------------------------------------------------------------------------------------

--Verificar registro existente
SELECT * FROM METODOSDEPAGO WHERE idPago = 5;

-- Eliminar el pago--
DELETE FROM PAGOS WHERE idPago = 5;

-- Verificar que ambos registros fueron eliminados--
SELECT * FROM METODOSDEPAGO WHERE idPago = 5;

--6 ACC -------------------------------------------------------------------------------------------------------

-- Verificar registro existente
SELECT * FROM METODOSDEPAGO WHERE idMetodoDePago = 66;

-- Eliminar el seguro
DELETE FROM SEGUROS WHERE idSeguro = 5038291467;

-- Verificar que idSeguro se estableció como NULL
SELECT * FROM METODOSDEPAGO WHERE idMetodoDePago = 66;

--7acc------------------------------------------------------------------------------------------------------------

-- Verificar datos existentes
SELECT * FROM CITAS WHERE cedulaPaciente = 1987654327;

-- Eliminar paciente 
DELETE FROM PACIENTES WHERE cedulaPaciente = 1987654327;

-- Confirmar eliminación en cascada
SELECT * FROM CITAS WHERE cedulaPaciente = 1987654327;

-- 8acc---------------------------------------------------------------------------------------------------------------

-- Verificar datos existentes
SELECT * FROM DETALLESCITA WHERE idDetalleCita = 101;

-- Eliminar el pago
DELETE FROM PAGOS WHERE idPago = 1;

-- Confirmar que idPago se estableció como NULL
SELECT * FROM DETALLESCITA WHERE idCita = 1;

--9 acc ---------------------------------------------------------------------------------------------------------------

-- Verificar datos existentes
SELECT * FROM DETALLESCITA WHERE cedulaPaciente = 1053323784;

-- Eliminar paciente 
DELETE FROM PACIENTES WHERE cedulaPaciente = 1053323784;

-- Confirmar eliminación en cascada
SELECT * FROM DETALLESCITA WHERE cedulaPaciente = 1053323784;

-- 10 acc -------------------------------------------------------------------------------------------------------------

--Verificar datos existentes
SELECT * FROM HISTORIASCLINICAS WHERE idPaciente = 'P0000001';

-- Eliminar paciente 
DELETE FROM PACIENTES WHERE idPaciente = 'P0000001';

-- Confirmar eliminación en cascada
SELECT * FROM HISTORIASCLINICAS WHERE idPaciente = 'P0000001';

-- 11 acc ---------------------------------------------------------------------------------------------------------------

--Verificar datos existentes
SELECT * FROM DETALLESHISTORIACLINICA WHERE idHistoriaClinica = 8;

-- Eliminar paciente 
DELETE FROM HISTORIASCLINICAS WHERE idHistoriaClinica = 8;

-- Confirmar eliminación en cascada
SELECT * FROM DETALLESHISTORIACLINICA WHERE idHistoriaClinica = 8;

-- 12 ACC --------------------------------------------------------------------------------------------------------------


--Verificar datos existentes
SELECT * FROM ODONTOLOGOS WHERE idConsultorio = 109 ;

-- Eliminar consultorio  
DELETE FROM CONSULTORIOS WHERE idConsultorio = 109;

-- Confirmar eliminación (SET NULL)
SELECT * FROM ODONTOLOGOS WHERE cedulaOdontologo = 1564357242 ;

--13 ACC --------------------------------------------------------------------------------------------------------------

--Verificar datos existentes
SELECT * FROM ODONTOLOGOS WHERE cedulaOdontologo = 1642764241;

--elimininar personal 
DELETE FROM PERSONAL WHERE cedulaPersonal = 1642764241 ;

--Confirmar eliminación en cascada
SELECT * FROM ODONTOLOGOS WHERE cedulaOdontologo = 1642764241;

-- 14 ACC ----------------------------------------------------------------------------------------------------------------

--Verificar datos existentes
SELECT * FROM PERSONAL WHERE idHojaDeVida = 11;

--Eliminar hoja de vida
DELETE FROM HOJASDEVIDA WHERE idHojaDeVida = 11;

--Confirmar eliminación en cascada
SELECT * FROM PERSONAL WHERE idHojaDeVida = 11 ;

-- 15 ACC ------------------------------------------------------------------------------------------------------------------

--Verificar datos existentes
SELECT * FROM OTROSPERSONAL WHERE cedulaPersonal = 1000000011;

--Eliminar personal 
DELETE FROM PERSONAL WHERE cedulaPersonal = 1000000011 ;

--Confirmar eliminación en cascada
SELECT * FROM OTROSPERSONAL WHERE cedulaPersonal = 1000000011 ;

-- 16 ACC --------------------------------------------------------------------------------------------------------------------

-- Verificar producto existente
SELECT * FROM PRODUCTOS WHERE idInventario = 101;

-- Eliminar el inventario
DELETE FROM INVENTARIOS WHERE idInventario = 101;

-- Confirmar que idInventario se estableció como NULL
SELECT * FROM PRODUCTOS WHERE idProducto = 1;

-- 17 acc ------------------------------------------------------------------------------------------------------------------------


-- Verificar inventario existente
SELECT * FROM INVENTARIOS WHERE idProveedor = 5004;

-- Eliminar el proveedor
DELETE FROM PROVEEDORES WHERE idProveedor = 5004;

-- Confirmar que idProveedor se estableció como NULL
SELECT * FROM INVENTARIOS WHERE idInventario = 104;

-- 18 acc --------------------------------------------------------------------------------------------------------------------------


-- Verificar el inventario existente
SELECT * FROM INVENTARIOS WHERE cedulaOdontologo = 1789012345;

-- Eliminar el odontólogo
DELETE FROM ODONTOLOGOS WHERE cedulaOdontologo = 1789012345;

-- Confirmar que cedulaOdontologo se estableció como NULL
SELECT * FROM INVENTARIOS WHERE idInventario = 108;

--- 19 acc --------------------------------------------------------------------------------------------------------------------------

-- Verificar el proveedor existente
SELECT * FROM PROVEEDORES WHERE idConsultorio = 113;

-- Eliminar el consultorio
DELETE FROM CONSULTORIOS WHERE idConsultorio = 113;

-- Confirmar que idConsultorio se estableció como NULL
SELECT * FROM PROVEEDORES WHERE idProveedor = 5013;

-- 20 acc ---------------------------------------------------------------------------------------------------------------------------

-- Verificar el insumo existente
SELECT * FROM INSUMOS WHERE idInventario = 115;

-- Eliminar el inventario
DELETE FROM INVENTARIOS WHERE idInventario = 115;

-- Confirmar que idInventario se estableció como NULL
SELECT * FROM INSUMOS WHERE codigo = 120005000106;









