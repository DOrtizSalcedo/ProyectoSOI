-- Tablas --
CREATE TABLE PACIENTES (
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    cedulaPaciente NUMBER(10) NOT NULL,
    telefono NUMBER(12) NOT NULL,
    correo VARCHAR(50) NOT NULL,
    idPaciente VARCHAR(8) NOT NULL,
    cedulaOdontologo NUMBER(10)
);

CREATE TABLE CALIFICACIONES (
    cedulaPaciente NUMBER(10) NOT NULL,
    idCita NUMBER(10) NOT NULL,
    puntuacion NUMBER(2) NOT NULL,
    comentario VARCHAR(500),
    idCalificacion VARCHAR(10) NOT NULL,
    aspectoConsiderar VARCHAR(15) NOT NULL
);

CREATE TABLE PAGOS (
    idPago NUMBER(10) NOT NULL,
    idCita NUMBER(10),
    fechaPago DATE NOT NULL,
    correoPaciente VARCHAR(50) NOT NULL,
    cedulaPaciente NUMBER(10),
    monto NUMBER(10) NOT NULL,
    motivoPago VARCHAR(100) NOT NULL,
    numeroFacturaElectronica NUMBER(15) NOT NULL,
    numeroFacturaConsultorio NUMBER(15) NOT NULL
);

CREATE TABLE METODOSDEPAGO (
    tipoMetodoPago VARCHAR(30) NOT NULL,
    aseguradora VARCHAR(20),
    idMetodoDePago NUMBER(15) NOT NULL,
    idPago NUMBER(10) NOT NULL,
    idSeguro NUMBER(10) 
);

CREATE TABLE SEGUROS (
    idSeguro NUMBER(10) NOT NULL,
    aseguradora VARCHAR(20),
    plann VARCHAR(20) NOT NULL,
    telefonoAseguradora NUMBER(10) NOT NULL,
    correoAseguradora VARCHAR(50) NOT NULL
);

CREATE TABLE CITAS (
    fecha DATE NOT NULL,
    hora TIMESTAMP NOT NULL,
    motivoConsulta VARCHAR(20) NOT NULL,
    odontologo VARCHAR(50) NOT NULL,
    sede VARCHAR(20) NOT NULL,
    idCita NUMBER(10) NOT NULL,
    cedulaPaciente NUMBER(10) NOT NULL
);

CREATE TABLE DETALLESCITA (
    idCita NUMBER(10) NOT NULL,
    idDetalleCita NUMBER(10) NOT NULL,
    estado VARCHAR(10) NOT NULL,
    descripcionCita VARCHAR(50),
    idPago NUMBER(10),
    cedulaPaciente NUMBER(10) NOT NULL
);

CREATE TABLE HISTORIASCLINICAS (
    idPaciente VARCHAR(8) NOT NULL,
    tratamiento VARCHAR(30) NOT NULL,
    archivoAdjunto VARCHAR(20) NOT NULL,
    datosOdontologo NUMBER(10) NOT NULL,
    fecha DATE NOT NULL,
    idHistoriaClinica NUMBER(10) NOT NULL
);

CREATE TABLE DETALLESHISTORIACLINICA (
    idTratamiento NUMBER(10) NOT NULL,
    descripcionTratamiento VARCHAR(100) NOT NULL,
    idMedicamento NUMBER(10) NOT NULL,
    medicamento VARCHAR(30),
    dosis VARCHAR(30),
    evolucionPaciente VARCHAR(100) NOT NULL,
    fechaEvolucion DATE NOT NULL,
    idDetalleH NUMBER(18) NOT NULL,
    fechaIngreso DATE NOT NULL,
    idHistoriaClinica NUMBER(10) NOT NULL
);

CREATE TABLE ODONTOLOGOS (
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    especialidad VARCHAR(20) NOT NULL,
    cedulaOdontologo NUMBER(10) NOT NULL,
    tarjetaProfesional NUMBER(10) NOT NULL,
    idConsultorio NUMBER(10) 
);

CREATE TABLE CONSULTORIOS (
    idConsultorio NUMBER(10) NOT NULL,
    capacidad NUMBER(1) NOT NULL,
    estado VARCHAR(15) NOT NULL
);

CREATE TABLE PERSONAL (
    departamento VARCHAR(50) NOT NULL,
    fechaContratacion DATE NOT NULL,
    estado VARCHAR(10) NOT NULL,
    salario NUMBER(7) NOT NULL,
    idHojaDeVida NUMBER(15),
    cargo VARCHAR(50) NOT NULL,
    cedulaPersonal NUMBER(10) NOT NULL
);

CREATE TABLE OTROSPERSONAL (
    departamento VARCHAR(50) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    tipoDeContrato VARCHAR(25) NOT NULL,
    cedulaPersonal NUMBER(16) NOT NULL,
    idOtrosPersonal NUMBER(10) NOT NULL,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE HOJASDEVIDA (
    habilidades VARCHAR(2000) NOT NULL,
    nivelEducacion VARCHAR(250) NOT NULL,
    certificaciones VARCHAR(250) NOT NULL,
    referencias VARCHAR(500) NOT NULL,
    foto VARCHAR(25) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    idHojaDeVida NUMBER(15) NOT NULL,
    experienciaLaboral VARCHAR(2000) NOT NULL,
    resumenProfesional VARCHAR(2000) NOT NULL
);

CREATE TABLE PRODUCTOS (
    idProducto NUMBER(10) NOT NULL,
    modeloProducto NUMBER(10) NOT NULL,
    descripcionProducto VARCHAR(50) NOT NULL,
    precio NUMBER(7) NOT NULL,
    tipoProducto VARCHAR(50) NOT NULL,
    instruccionUso VARCHAR(500) NOT NULL,
    nombreProducto VARCHAR(100) NOT NULL,
    stock NUMBER(3),
    estado VARCHAR(50) NOT NULL,
    idInventario NUMBER(10)
);

CREATE TABLE INVENTARIOS (
    idInventario NUMBER(10) NOT NULL,
    fechaUltimaRevision DATE NOT NULL,
    totalInventario NUMBER(3) NOT NULL,
    ubicacion VARCHAR(50) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    idProveedor NUMBER(10),
    cedulaOdontologo NUMBER(10)
);

CREATE TABLE PROVEEDORES (
    fecha DATE NOT NULL,
    unidadPrecio DECIMAL(10,2) NOT NULL,
    cantidad NUMBER(3) NOT NULL,
    nombreCliente VARCHAR(50) NOT NULL,
    idProveedor NUMBER(10) NOT NULL,
    nombreProveedor VARCHAR(50) NOT NULL,
    idConsultorio NUMBER(10) 
);

CREATE TABLE INSUMOS (
    codigo NUMBER(12) NOT NULL,
    nombreClinico VARCHAR(50) NOT NULL,
    caducidad VARCHAR(50) NOT NULL,
    loteFabricante NUMBER(14) NOT NULL,
    descripcion VARCHAR(300) NOT NULL,
    clasificacion VARCHAR(50) NOT NULL,
    idInventario NUMBER(10) 
);