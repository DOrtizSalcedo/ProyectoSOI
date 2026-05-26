--CRUDNOOK

-- cédula obligatoria
BEGIN
  PC_PACIENTES.AD_PACIENTES('Juan','Pérez',NULL,123456789,'juan@mail.com','P1001',12345);
END;
-- ID obligatorio
BEGIN
  PC_PACIENTES.AD_PACIENTES('Ana', 'Gómez',987654321,987654321,'ana@mail.com',NULL,12345);
END;
--Paciente inexistente
BEGIN
  PC_PACIENTES.MOD_PACIENTES( 555555555,'nuevo@mail.com',1252790321 );
END;
-- ID cita obligatorio
BEGIN
  PC_PACIENTES.AD_CALIFICACIONES(123456789, NULL, 5,'Excelente servicio','CAL001','Odontólogo');
END;
--Calificación inexistente
BEGIN
  PC_PACIENTES.EL_CALIFICACIONES( 'CAL999');
END;
-- Fecha y hora nulas
BEGIN
  PC_CITAS.AD_CITAS( NULL,NULL,'Limpieza','Dr. Smith','Principal',1001, 123456789);
END;
--CITA INEXISTENTE
BEGIN
  PC_CITAS.MOD_CITAS(SYSDATE,SYSTIMESTAMP, 9999);
END;
--Detalle inexistente
BEGIN
  PC_CITAS.EL_DETALLESCITA(9999);
END;
--Cédula nula
BEGIN
  PC_ODONTOLOGOS.AD_ODONTOLOGOS('Carlos','López','Ortodoncia', NULL,54321, 120);
END;
--Odontólogo inexistente
BEGIN
  PC_ODONTOLOGOS.MOD_CODONTOLOGOS('Endodoncia', 213356);
END;
-- ID nulo
BEGIN
  PC_ODONTOLOGOS.AD_CONSULTORIOS( NULL,'5 pacientes','Disponible');
END;
--Consultorio inexistente
BEGIN
  PC_ODONTOLOGOS.MOD_CONSULTORIOS(1234, 'Mantenimiento');
END;
--ID pago nulo
BEGIN
  PC_PAGOS.AD_PAGOS( NULL,1001, SYSDATE,'cliente@mail.com', 123456789,150000, 'Consulta', 5001, 6001);
END;
--Pago inexistente
BEGIN
  PC_PAGOS.MOD_PAGOS(SYSDATE, 9999 );
END;
--Seguro inexistente
BEGIN
  PC_PAGOS.MOD_SEGUROS( 9999, 'Platino', 1234567,'info@segurosxyz.com');
END;
-- ID paciente nulo
BEGIN
  PC_HISTORIASCLINICAS.AD_HISTORIASCLINICAS( NULL, 'Limpieza','historia.pdf','Dr. Smith',SYSDATE, 7001);
END;
--Historia inexistente
BEGIN
  PC_HISTORIASCLINICAS.MOD_HISTORIASCLINICAS('Ortodoncia', 'nuevo.pdf', 'Dr. Jones',0987);
END;
--Detalle inexistente
BEGIN
  PC_HISTORIASCLINICAS.MOD_DETALLESHISTORIACLINICA(9999, 'Nuevo medicamento','2 cada 12 horas','Estable');
END;
-- ID proveedor nulo
BEGIN
  PC_PROVEEDORES.AD_PROVEEDORES(SYSDATE, 50000,10, 'Clínica Dental', NULL,'Suministros Dentales SA',1245);
END;
--Proveedor inexistente
BEGIN
  PC_PROVEEDORES.MOD_PROVEEDORES(SYSDATE,55000,15, 04278);
END;
-- Proveedor con inventarios asociados
BEGIN
  PC_PROVEEDORES.EL_PROVEEDORES( 5015);
END;
--ID producto nulo
BEGIN
  PC_PROVEEDORES.AD_PRODUCTOS( NULL, 2023, 'Silla dental',2500000,'Equipo','Manual incluido','Silla Dental Profesional', 5,'Nuevo',9001);
END;
--Insumo inexistente
BEGIN
  PC_PROVEEDORES.EL_INSUMOS( 9999);
END;