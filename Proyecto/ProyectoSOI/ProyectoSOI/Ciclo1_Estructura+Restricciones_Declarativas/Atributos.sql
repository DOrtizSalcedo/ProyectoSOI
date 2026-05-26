-- Atributos --
ALTER TABLE CALIFICACIONES
ADD CONSTRAINT CK_CALIFICACIONES_puntuacion CHECK (puntuacion >= 0 AND puntuacion <= 10);

ALTER TABLE CALIFICACIONES
ADD CONSTRAINT CK_CALIFICACIONES_aspectoConsiderar CHECK (aspectoConsiderar IN ('Odontologo', 'Servicio', 'Instalaciones'));

ALTER TABLE PAGOS
ADD CONSTRAINT CK_PAGOS_monto CHECK (monto > 0);

ALTER TABLE METODOSDEPAGO
ADD CONSTRAINT CK_METODOSDEPAGO_tipoMetodoPago CHECK (tipoMetodoPago IN ('Tarjeta debito', 'Tarjeta credito', 'Efectivo', 'Transferencia bancaria'));

ALTER TABLE SEGUROS
ADD CONSTRAINT CK_SEGUROS_plann CHECK (plann IN ('Plan basico', 'Plan premium', 'Plan prepagada', 'Plan estudiantil'));

ALTER TABLE HISTORIASCLINICAS
ADD CONSTRAINT CK_HISTORIASCLINICAS_archivoAdjunto CHECK (archivoAdjunto LIKE '%.pdf' OR archivoAdjunto LIKE '%.jpg' OR archivoAdjunto LIKE '%.png');

ALTER TABLE CONSULTORIOS
ADD CONSTRAINT CK_CONSULTORIOS_capacidad CHECK (capacidad >= 1 AND capacidad <= 2);

ALTER TABLE CONSULTORIOS
ADD CONSTRAINT CK_CONSULTORIOS_estado CHECK (estado IN('Activo', 'Inactivo', 'Mantenimiento'));

ALTER TABLE PERSONAL
ADD CONSTRAINT CK_PERSONAL_estado CHECK (estado IN('Activo', 'Inactivo'));

ALTER TABLE OTROSPERSONAL
ADD CONSTRAINT CK_OTROSPERSONAL_tipoDeContrato CHECK (tipoDeContrato IN('Indefinido', 'Fijo', 'Aprendizaje'));

ALTER TABLE HOJASDEVIDA 
ADD CONSTRAINT CK_HOJASDEVIDA_FOTO CHECK (foto LIKE '%.pdf' OR foto LIKE '%.jpg' OR foto LIKE '%.png');

ALTER TABLE PRODUCTOS
ADD CONSTRAINT CK_PRODUCTOS_tipoProducto CHECK (tipoProducto IN('Farmaceutico', 'Preventivo', 'Ortodoncia', 'Equipos'));

ALTER TABLE PRODUCTOS
ADD CONSTRAINT CK_PRODUCTOS_estado CHECK (estado IN('Disponible', 'Descontinuado'));

ALTER TABLE PRODUCTOS
ADD CONSTRAINT CK_PRODUCTOS_stock CHECK (stock >=0);

ALTER TABLE INVENTARIOS
ADD CONSTRAINT CK_INVENTARIOS_ubicacion CHECK (ubicacion IN ('Consultorio 1', 'Consultorio 2', 'Bodega'));

ALTER TABLE INVENTARIOS
ADD CONSTRAINT CK_INVENTARIOS_estado CHECK (estado IN ('Activo', 'Inactivo', 'En auditoria'));

ALTER TABLE PROVEEDORES
ADD CONSTRAINT CK_PROVEEDORES_cantidad CHECK (cantidad >= 0 AND cantidad <= 9);

ALTER TABLE INSUMOS
ADD CONSTRAINT CK_INSUMOS_clasificacion CHECK (clasificacion IN ('Material clinico', 'Desechable', 'Consumible'));