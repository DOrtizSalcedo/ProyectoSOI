--TUPLAS--

--CRUD ROSADO------------------------------------------------------------------------------------------------------

--PACIENTE, CALIFICACION --

-- Un paciente no puede tener la misma cédula que un odontólogo  --

ALTER TABLE PACIENTES
ADD CONSTRAINT CK_PACIENTE_ODONTOLOGO_DISTINTO
CHECK (cedulaPaciente <> cedulaOdontologo OR cedulaOdontologo IS NULL);

--La puntuación debe estar entre 1-10 y si es menor a 3, requiere comentario --

ALTER TABLE CALIFICACIONES
ADD CONSTRAINT ck_calificacion_completa
CHECK (puntuacion >= 3 OR comentario IS NOT NULL);

-- CRUD AZUL-------------------------------------------------------------------------------------------------------

--CITAS, DETALLESCITA--
--si la cita es en la sede principal entonces necesariamente tiene que tener motivo de consulta--
ALTER TABLE CITAS
ADD CONSTRAINT CHK_MOTIVO_SEDE_PRINCIPAL_VALIDO
CHECK ((sede = 'Sede principal' AND motivoConsulta IS NOT NULL) OR(sede != 'Sede principal'));

--Si la cita está COMPLETADA, debe tener un pago asociado--
ALTER TABLE DETALLESCITA
ADD CONSTRAINT CK_DETALLE_ESTADO_PAGO
CHECK ((estado != 'Completada') OR (idPago IS NOT NULL));


--CRUD MORADO -----------------------------------------------------------------------------------------------------

--HISTORIASCLINICAS, DETALLESHISTORIACLINICA ---

-- La fecha de evolución no puede ser anterior a la fecha de ingreso
ALTER TABLE DETALLESHISTORIACLINICA
ADD CONSTRAINT CK_DETALLE_FECHAS_CONSISTENTES
CHECK (fechaEvolucion >= fechaIngreso);

--Si se especifica medicamento, debe tener dosis

ALTER TABLE DETALLESHISTORIACLINICA
ADD CONSTRAINT CK_DETALLE_MEDICAMENTO_COMPLETO
CHECK ((medicamento IS NULL AND dosis IS NULL) OR (medicamento IS NOT NULL AND dosis IS NOT NULL));

-- CRUD AMARILLO---------------------------------------------------------------------------------------------------

--PAGO, METODODEPAGO, SEGURO----

--el correo debe tener indicado el plan al que corresponde--

ALTER TABLE SEGUROS
ADD CONSTRAINT CK_CORREO_POR_PLAN
CHECK ((plann = 'Plan basico' AND correoAseguradora LIKE '%@basico.%') OR (plann = 'Plan premium' AND correoAseguradora LIKE '%@premium.%') OR (plann NOT IN ('Plan basico', 'Plan premium')));

--el numero de telefono depende del plan ----
ALTER TABLE SEGUROS
ADD CONSTRAINT CK_TELEFONO_POR_PLAN
CHECK ((plann = 'Plan premium' AND telefonoAseguradora LIKE '6%') OR (plann = 'Plan prepagada' AND telefonoAseguradora LIKE '7%')  OR (plann NOT IN ('Plan premium', 'Plan prepagada')));

-- CRUD ROJO ---------------------------------------------------------------------------------------------------

-- CONSULTORIO, ODONTOLOGO, OTROSPERSONAL, PERSONAL --

--La cédula y tarjeta profesional deben ser diferentes--

ALTER TABLE ODONTOLOGOS
ADD CONSTRAINT CK_CEDULA_TARJETA_DISTINTAS
CHECK (cedulaOdontologo <> tarjetaProfesional);


-- validacion salario minimo para algunos departamentos---

ALTER TABLE PERSONAL
ADD CONSTRAINT CK_SALARIO_MINIMO_CARGO
CHECK ((departamento = 'Odontología' AND salario >= 2000000) OR (departamento = 'Recursos Humanos' AND salario >= 1200000) OR (departamento = 'Sistemas' AND salario >= 5000000) OR (departamento = 'Marketing' AND salario >= 1200000)OR(departamento NOT IN ('Odontología', 'Recursos Humanos', 'Sistemas', 'Marketing')));

-- CRUD VERDE ----------------------------------------------------------------------------------------------------------

-- El estado debe coincidir con stock

ALTER TABLE PRODUCTOS
ADD CONSTRAINT CK_PRODUCTO_ESTADO_STOCK
CHECK ((estado = 'Disponible' AND stock > 0) OR (estado = 'Descontinuado' AND stock = 0));


-- Validación de estado coincide con la cantidad del inventario
ALTER TABLE INVENTARIOS
ADD CONSTRAINT ck_inventario_estado_cantidad
CHECK (
    (estado = 'Activo' AND totalInventario > 0) OR
    (estado = 'Inactivo' AND totalInventario = 0) OR
    (estado = 'En auditoria' AND totalInventario >= 0)
);




