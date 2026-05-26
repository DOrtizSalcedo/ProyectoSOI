-- Vistas --
-- Citas Programadas --
CREATE VIEW CITA_PROGRAMADA AS
SELECT CT.idCita, CT.fecha, CT.hora, CT.motivoConsulta, CT.sede, PC.nombre AS pacienteNombre, PC.apellido AS pacienteApellido, OD.nombre AS odontologoNombre, OD.apellido AS odontologoApellido, OD.especialidad
FROM CITAS CT
JOIN PACIENTES PC ON CT.cedulaPaciente = PC.cedulaPaciente
JOIN ODONTOLOGOS OD ON PC.cedulaOdontologo = OD.cedulaOdontologo;

-- Pagos Realizados con Método de pago y Seguro --
CREATE VIEW PAGOS_METODO_SEGURO AS
SELECT PAG.idPago, PAG.fechaPago, PAG.monto, PAG.motivoPago, PAG.numeroFacturaElectronica, PAG.numeroFacturaConsultorio, MPG.tipoMetodoPago, SEG.aseguradora AS seguroPaciente, SEG.plann AS planSeguroPaciente
FROM PAGOS PAG
LEFT JOIN METODOSDEPAGO MPG ON PAG.idPago = MPG.idPago
LEFT JOIN SEGUROS SEG ON MPG.idSeguro = SEG.idSeguro;

-- Calificaciones y comentarios de un paciente --
CREATE VIEW CALIFICACION_PACIENTE AS
SELECT CAL.cedulaPaciente, PC.nombre, PC.apellido, CAL.idCita, CAL.puntuacion, CAL.comentario, CAL.aspectoConsiderar
FROM CALIFICACIONES CAL
JOIN PACIENTES PC ON CAL.cedulaPaciente = PC.cedulaPaciente;

-- Inventario por Odontologo --
CREATE VIEW INVENTARIOS_ODONTOLOGO AS
SELECT INV.idInventario, INV.fechaUltimaRevision, INV.totalInventario, INV.ubicacion, INV.estado, OD.nombre AS odontologoNombre, OD.apellido AS odontologoApellido
FROM INVENTARIOS INV
JOIN ODONTOLOGOS OD ON INV.cedulaOdontologo = OD.cedulaOdontologo;

-- Personal contratado con hoja de vida --
CREATE VIEW PERSONAL_HOJADEVIDA AS
SELECT PR.cedulaPersonal, PR.departamento, PR.cargo, PR.fechaContratacion, PR.estado, PR.salario, HV.nivelEducacion, HV.experienciaLaboral, HV.certificaciones, HV.habilidades, HV.correo
FROM PERSONAL PR
LEFT JOIN HOJASDEVIDA HV ON PR.idHojaDeVida = HV.idHojaDeVida;