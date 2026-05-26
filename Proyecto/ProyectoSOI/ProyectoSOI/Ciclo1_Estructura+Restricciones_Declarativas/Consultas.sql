-- Consultas --
/* Consultar si el paciente tiene cita ese dia. */

SELECT PACIENTES.nombre, PACIENTES.apellido, CITAS.fecha, CITAS.hora
FROM CITAS
JOIN PACIENTES ON CITAS.cedulaPaciente = PACIENTES.cedulaPaciente
WHERE CITAS.fecha = TO_DATE('2023-03-10', 'YYYY-MM-DD') AND PACIENTES.cedulaPaciente = 1001200001;

/* Consultar los pagos realizados por cada paciente. */

SELECT PACIENTES.nombre, PACIENTES.apellido, CITAS.fecha AS fecha_Cita, PAGOS.monto, PAGOS.fechaPago AS fecha_pago
FROM PAGOS
JOIN PACIENTES ON PAGOS.cedulaPaciente = PACIENTES.cedulaPaciente
JOIN CITAS ON CITAS.cedulaPaciente = PAGOS.cedulaPaciente
WHERE PACIENTES.nombre = 'Luis'

/* Consultar las calificaciones que se le han dado a los odontologos. */

SELECT CALIFICACIONES.puntuacion, CALIFICACIONES.comentario, CALIFICACIONES.aspectoConsiderar
FROM CALIFICACIONES
WHERE aspectoConsiderar = 'Odontologo'

/* Consultar el odontologo que tiene mas citas ese dia. */

SELECT CITAS.odontologo, CITAS.hora
FROM CITAS
WHERE CITAS.fecha = TO_DATE('2023-03-10', 'YYYY-MM-DD')
  AND CITAS.odontologo = (
      SELECT odontologo
      FROM CITAS
      WHERE fecha = TO_DATE('2023-03-10', 'YYYY-MM-DD') 
      GROUP BY odontologo
      ORDER BY COUNT(odontologo) DESC
      FETCH FIRST 1 ROW ONLY
  );
    
/* Consultar los metodos de pago mas usados. */

SELECT tipoMetodoPago, COUNT(tipoMetodoPago) AS "CantidadTipoMetodo"
FROM METODOSDEPAGO
GROUP BY tipoMetodoPago
ORDER BY tipoMetodoPago DESC
FETCH FIRST 1 ROW ONLY;

/*Consultar los insumos y el material odontológico del Sistema Odontologico Integral.*/
--Detalle del reporte: mostrar la cantidad de productos que hay e insumos en el inventario y su ID.--

SELECT 
    'PRODUCTO' AS tipo,
    PRODUCTOS.idProducto AS id,
    PRODUCTOS.nombreProducto AS nombre,
    PRODUCTOS.stock AS cantidad,
    INVENTARIOS.idInventario
FROM 
    PRODUCTOS
JOIN 
    INVENTARIOS ON PRODUCTOS.idInventario = INVENTARIOS.idInventario

UNION ALL

SELECT 
    'INSUMO' AS tipo,
    INSUMOS.codigo AS id,
    INSUMOS.nombreClinico AS nombre,
    INVENTARIOS.totalInventario AS cantidad,
    INVENTARIOS.idInventario
FROM 
    INSUMOS
JOIN 
    INVENTARIOS ON INSUMOS.idInventario = INVENTARIOS.idInventario
ORDER BY 
    tipo, id;

/* Consultar las historias clínicas de los pacientes que tienen cita el presente dia*/

SELECT HISTORIASCLINICAS.idHistoriaClinica, DETALLESHISTORIACLINICA.idTratamiento ,DETALLESHISTORIACLINICA.descripcionTratamiento , DETALLESHISTORIACLINICA.medicamento, DETALLESHISTORIACLINICA.evolucionPaciente, DETALLESHISTORIACLINICA.fechaIngreso
FROM CITAS
    JOIN PACIENTES ON CITAS.cedulaPaciente  = PACIENTES.cedulaPaciente
    JOIN HISTORIASCLINICAS ON PACIENTES.idPaciente = HISTORIASCLINICAS.idPaciente
    JOIN DETALLESHISTORIACLINICA ON  HISTORIASCLINICAS.idHistoriaClinica = DETALLESHISTORIACLINICA.idHistoriaClinica
WHERE CITAS.fecha = TO_DATE('2023-06-16', 'YYYY-MM-DD')

/*Consultar los odontólogos disponibles*/
--Mostrar el consultorio y su odontólogo, además de los pacientes que tenga agendados.--

SELECT CONSULTORIOS.idConsultorio, ODONTOLOGOS.nombre, ODONTOLOGOS.apellido, CONSULTORIOS.estado, PACIENTES.nombre, PACIENTES.apellido, CITAS.fecha, CITAS.hora
FROM CONSULTORIOS
    JOIN ODONTOLOGOS ON CONSULTORIOS.idConsultorio = ODONTOLOGOS.idConsultorio
    JOIN PACIENTES ON ODONTOLOGOS.cedulaOdontologo = PACIENTES.cedulaOdontologo
    JOIN CITAS ON  PACIENTES.cedulaPaciente = CITAS.cedulaPaciente
WHERE CONSULTORIOS.estado = 'Activo' 

 

