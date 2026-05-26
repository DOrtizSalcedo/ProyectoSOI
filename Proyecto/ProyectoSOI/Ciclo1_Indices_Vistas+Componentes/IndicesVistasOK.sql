-- IndicesVistasOK --
-- Cita Programada de David --
SELECT *
FROM CITA_PROGRAMADA
WHERE fecha >= TO_DATE('2023-12-01', 'YYYY-MM-DD')
  AND fecha <= TO_DATE('2023-12-31', 'YYYY-MM-DD')
  AND pacienteNombre LIKE 'David%'
ORDER BY fecha, hora;

-- Pago hecho entre el 01 de enero y 31 de mayo de 2024 --
SELECT idPago, fechaPago, monto, tipoMetodoPago, seguroPaciente, planSeguroPaciente
FROM PAGOS_METODO_SEGURO
WHERE fechaPago BETWEEN TO_DATE('2025-01-01', 'YYYY-MM-DD') AND TO_DATE('2025-05-31', 'YYYY-MM-DD')
  AND tipoMetodoPago = 'Efectivo';

-- Calificacion del paciente con cedula 1234567890 --
SELECT cedulaPaciente, nombre, apellido, idCita, puntuacion, comentario
FROM CALIFICACION_PACIENTE
WHERE cedulaPaciente = 1234567890
ORDER BY puntuacion DESC;

-- Inventario hecho por el odontologo Elena y el estado sea Activo --
SELECT idInventario, fechaUltimaRevision, totalInventario, ubicacion, estado, odontologoNombre, odontologoApellido
FROM INVENTARIOS_ODONTOLOGO
WHERE odontologoNombre LIKE 'Elena%' AND estado = 'Activo';

-- Hoja de vida del personal con un estado Activo --
SELECT cedulaPersonal, departamento, cargo, fechaContratacion, nivelEducacion, experienciaLaboral, correo
FROM PERSONAL_HOJADEVIDA
WHERE departamento = 'Contabilidad' AND estado = 'Activo'
ORDER BY fechaContratacion DESC;