CREATE OR REPLACE PACKAGE PC_PACIENTES IS
    
    PROCEDURE AD_PACIENTES(xnombre IN VARCHAR, xapellido IN VARCHAR, xcedulaPaciente IN NUMBER, xtelefono IN NUMBER, xcorreo IN VARCHAR, xidPaciente IN VARCHAR,cedulaOdontologo IN NUMBER);
    PROCEDURE MOD_PACIENTES(xtelefono IN Number, xcorreo IN VARCHAR, xcedulaPaciente IN NUMBER);
    FUNCTION  CO_PACIENTES(XidPaciente IN NUMBER) RETURN SYS_REFCURSOR;
    PROCEDURE AD_CALIFICACIONES(xcedulaPaciente IN NUMBER, xidCita IN NUMBER, xpuntuacion IN NUMBER, xcomentario IN VARCHAR, xidCalificacion IN VARCHAR, xaspectoConsiderar IN VARCHAR);
    PROCEDURE MOD_CALIFICACIONES(xidCalificacion IN VARCHAR, xpuntuacion IN NUMBER, xcomentario IN VARCHAR, xaspectoConsiderar IN VARCHAR);
    PROCEDURE EL_CALIFICACIONES(xidCalificacion IN VARCHAR);
    FUNCTION  CO_CALIFICACIONES(xidCalificacion IN VARCHAR)RETURN SYS_REFCURSOR;
    FUNCTION  CO_CALIFICACIONES_PACIENTES(xaspectadoConsidear IN VARCHAR)RETURN SYS_REFCURSOR;
    FUNCTION CO_PACIENTES_NUEVOS(cedulaPaciente IN NUMBER, nombre IN VARCHAR, apellido IN VARCHAR) RETURN SYS_REFCURSOR;
END PC_PACIENTES;
--------------------------------------------------------------------------------
--------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE PC_CITAS IS
    
    PROCEDURE AD_CITAS(xfecha IN DATE, xhora IN TIMESTAMP, xmotivoConsulta IN VARCHAR, xodontologo IN VARCHAR, xsede IN VARCHAR, xidCita IN NUMBER,xcedulaPaciente IN NUMBER );
    PROCEDURE MOD_CITAS(xfecha IN DATE, xhora IN TIMESTAMP,xidCita IN NUMBER);
    FUNCTION  CO_CITAS(xidCita IN NUMBER) RETURN SYS_REFCURSOR; 
    PROCEDURE EL_CITAS(xidCita IN NUMBER);
    
    PROCEDURE AD_DETALLESCITA(xidCita IN NUMBER, xidDetalleCita IN NUMBER, xestado IN VARCHAR, xdescripcionCita IN VARCHAR, xidPago IN NUMBER, xcedulaPaciente IN NUMBER);
    PROCEDURE MOD_DETALLESCITA (xidCita IN NUMBER,  xestado IN VARCHAR, xdescripcionCita IN VARCHAR);
    FUNCTION  CO_DETALLESCITA(xidDetalleCita IN NUMBER) RETURN SYS_REFCURSOR;
    PROCEDURE EL_DETALLESCITA (xidDetalleCita IN NUMBER);
    FUNCTION  CO_PACIENTE_DIA (xidCita IN NUMBER, xfecha IN DATE , xhora IN TIMESTAMP, xcedulaPaciente IN NUMBER, xmotivoConsulta IN VARCHAR) RETURN SYS_REFCURSOR;
END PC_CITAS;
--------------------------------------------------------------------------------
--------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE PC_ODONTOLOGOS IS

    PROCEDURE AD_ODONTOLOGOS(xnombre IN VARCHAR, xapellido IN VARCHAR, xespecialidad IN VARCHAR, xcedulaOdontologo IN NUMBER, xtarjetaProfesional IN NUMBER,xidConsultorio IN NUMBER);
    PROCEDURE MOD_CODONTOLOGOS(xespecialidad IN VARCHAR,xcedulaOdontologo IN NUMBER );
    FUNCTION  CO_CODONTOLOGOS(xnombre IN VARCHAR, xapellido IN VARCHAR, xespecialidad IN VARCHAR, xcedulaOdontologo IN NUMBER, xtarjetaProfesional IN NUMBER) RETURN SYS_REFCURSOR;   
    PROCEDURE EL_ODONTOLOGOS(xespecialidad IN VARCHAR,xcedulaOdontologo IN NUMBER );
    
    PROCEDURE AD_CONSULTORIOS(xidConsultorio IN VARCHAR, xcapacidad IN VARCHAR, xestado IN VARCHAR);
    PROCEDURE MOD_CONSULTORIOS (xidConsultorio IN VARCHAR, xestado IN VARCHAR);
    FUNCTION  CO_CONSULTORIOS(xidConsultorio IN VARCHAR)RETURN SYS_REFCURSOR;   
    PROCEDURE EL_CONSULTORIOS(xidConsultorio IN VARCHAR);
    
    PROCEDURE AD_PERSONAL (xdepartamento IN VARCHAR, xfechaContratacion IN DATE, xestado IN VARCHAR, xsalario IN NUMBER, xidHojaDeVida IN NUMBER, xcargo IN VARCHAR, xcedulaPersonal IN NUMBER);
    PROCEDURE MOD_PERSONAL (xdepartamento IN VARCHAR, xestado IN VARCHAR, xsalario IN NUMBER, xidHojaDeVida IN NUMBER,xcedulaPersonal IN NUMBER);
    FUNCTION  CO_PERSONAL ( xidHojaDeVida IN NUMBER)RETURN SYS_REFCURSOR;   
    
    PROCEDURE AD_OTROSPERSONAL (xdepartamento IN VARCHAR , xcargo IN VARCHAR, xtipoDeContrato IN VARCHAR, xcedulaPersonal IN NUMBER, xidOtrosPersonal IN NUMBER, xnombre IN VARCHAR);
    PROCEDURE MOD_OTROSPERSONAL (xdepartamento IN VARCHAR, xcargo IN VARCHAR, xidOtrosPersonal IN NUMBER,xcedulaPersonal IN NUMBEr);
    FUNCTION  CO_OTROSPERSONAL (xidOtrosPersonal IN NUMBER )RETURN SYS_REFCURSOR;   
    
    PROCEDURE AD_HOJASDEVIDA(xhabilidades IN VARCHAR, xnivelEducacion IN VARCHAR, xcertificaciones IN VARCHAR, xreferencias IN VARCHAR, xfoto IN VARCHAR, xcorreo IN VARCHAR, xidHojaDeVida IN NUMBER, xexperienciaLaboral IN VARCHAR, xresumenProfesional IN VARCHAR);
    PROCEDURE MOD_HOJASDEVIDA(xhabilidades IN VARCHAR , xnivelEducacion IN VARCHAR,xcorreo IN VARCHAR, xidHojaDeVida IN NUMBER);
    FUNCTION CO_HOJASDEVIDA( xidHojaDeVida IN NUMBER) RETURN SYS_REFCURSOR;   
    
    FUNCTION CO_ODONTOLOGOS_DISPONIBLES(xestado IN VARCHAR) RETURN SYS_REFCURSOR; 
    
END PC_ODONTOLOGOS;

--------------------------------------------------------------------------------
--------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE PC_PAGOS IS
    PROCEDURE AD_PAGOS(xidPago IN NUMBER, xidCita IN NUMBER, xfechaPago IN DATE, xcorreoPaciente IN VARCHAR, xcedulaPaciente IN NUMBER, xmonto IN NUMBER, xmotivoPago IN VARCHAR, xnumeroFacturaElectronica IN NUMBER, xnumeroFacturaConsultorio IN NUMBER);
    PROCEDURE MOD_PAGOS(xFecha IN DATE,xidPago IN NUMBER);
    FUNCTION  CO_PAGOS(xidPago IN NUMBER) RETURN SYS_REFCURSOR;   
    
    PROCEDURE AD_METODOSDEPAGO(xtipoMetodoPago IN VARCHAR , xaseguradora IN VARCHAR, xidMetodoDePago IN NUMBER, xidSeguro IN NUMBER, xidPago IN NUMBER);
    PROCEDURE MOD_METODOSDEPAGO (xtipoMetodoPago IN VARCHAR,xidMetodoDePago IN NUMBER);
    FUNCTION  CO_METODOSDEPAGO (xidMetodoDePago IN NUMBER) RETURN SYS_REFCURSOR;  
    
    PROCEDURE AD_SEGUROS (xidSeguro IN NUMBER , xaseguradora IN VARCHAR, xplann IN VARCHAR, xtelefonoAseguradora IN NUMBER, xcorreoAseguradora IN VARCHAR);
    PROCEDURE MOD_SEGUROS (xidSeguro IN NUMBER, xplann IN VARCHAR, xtelefonoAseguradora IN NUMBER, xcorreoAseguradora IN VARCHAR);
    FUNCTION CO_SEGUROS (xidSeguro IN NUMBER) RETURN SYS_REFCURSOR;
    
    FUNCTION  CO_PAGO_PACIENTE(xnombre IN VARCHAR,xapellido IN VARCHAR, xcedulaPaciente IN NUMBER, xidPago IN NUMBER, xfechaPago IN DATE, xidMetodoDePago IN NUMBER, fecha IN DATE, monto IN NUMBER, fechaPago IN NUMBER) RETURN SYS_REFCURSOR;  
    FUNCTION  CO_RENT_TRAT(xidPago IN NUMBER , xfechaPago IN DATE, xtratamiento IN VARCHAR) RETURN SYS_REFCURSOR;  
    FUNCTION  CO_SALD_CUENTAS(xidPago IN NUMBER , xfechaPago IN DATE , xidMetodoDePago IN NUMBER, xefectivo IN NUMBER, xtarjetaCredito IN NUMBER, xtarjetaDebito IN NUMBER, xaseguradora IN VARCHAR) RETURN SYS_REFCURSOR;  
    
END PC_PAGOS;

--------------------------------------------------------------------------------
--------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE PC_HISTORIASCLINICAS IS

    PROCEDURE AD_HISTORIASCLINICAS(xidPaciente IN VARCHAR, xtratamiento IN VARCHAR, xarchivoAdjunto IN VARCHAR, xdatosOdontologo IN VARCHAR, xfecha IN DATE, xidHistoriaClinica IN NUMBER) ;
    PROCEDURE MOD_HISTORIASCLINICAS(xtratamiento IN VARCHAR, xarchivoAdjunto IN VARCHAR, xdatosOdontologo IN VARCHAR, xidHistoriaClinica IN NUMBER);
    FUNCTION  CO_HISTORIASCLINICAS(xidHistoriaClinica IN NUMBER) RETURN SYS_REFCURSOR;
    
    PROCEDURE AD_DETALLESHISTORIACLINICA (xidTratamiento IN NUMBER, xdescripcionTratamiento IN VARCHAR, xidMedicamento IN NUMBER, xmedicamento IN VARCHAR, xdosis IN VARCHAR, xevolucionPaciente IN VARCHAR, xfechaEvolucion IN DATE, xidDetalleH IN NUMBER, xfechaIngreso IN DATE, xidHistoriaClinica IN NUMBER);
    PROCEDURE MOD_DETALLESHISTORIACLINICA (xidDetalleH IN NUMBER, xmedicamento IN VARCHAR, xdosis IN VARCHAR, xevolucionPaciente IN VARCHAR);
    FUNCTION CO_DETALLESHISTORIACLINICA (xidDetalleH IN NUMBER) RETURN SYS_REFCURSOR;
    FUNCTION CO_ACT_HISTOCLINICAS( xfecha IN DATE ) RETURN SYS_REFCURSOR;

END PC_HISTORIASCLINICAS;
--------------------------------------------------------------------------------
--------------------------------------------------------------------------------

CREATE OR REPLACE PACKAGE PC_PROVEEDORES IS
    PROCEDURE AD_PROVEEDORES(xfecha IN DATE, xunidadPrecio IN NUMBER, xcantidad IN NUMBER, xnombreCliente IN VARCHAR, xidProveedor IN NUMBER, xnombreProveedor IN VARCHAR, xidconsultorio IN NUMBER);
    PROCEDURE MOD_PROVEEDORES(xfecha IN DATE, xunidadPrecio IN NUMBER, xcantidad IN NUMBER,xidProveedor IN NUMBER);
    FUNCTION  CO_PROVEEDORES(xidProveedor IN NUMBER) RETURN SYS_REFCURSOR;
    PROCEDURE EL_PROVEEDORES(xidProveedor IN NUMBER) ;
    
    PROCEDURE AD_INVENTARIOS (xidInventario IN NUMBER, xfechaUltimaRevision IN DATE, xtotalInventario IN NUMBER, xubicacion IN VARCHAR, xestado IN VARCHAR, xidProveedor IN NUMBER, xcedulaOdontologo IN NUMBER) ;
    PROCEDURE MOD_INVENTARIOS (xidProveedor IN NUMBER, xfechaUltimaRevision IN DATE, xtotalInventario IN NUMBER, xubicacion IN VARCHAR, xestado IN VARCHAR,xidInventario IN NUMBER);
    FUNCTION  CO_INVENTARIOS( xidInventario IN NUMBER)RETURN SYS_REFCURSOR;
    PROCEDURE EL_INVENTARIOS( xidInventario IN NUMBER);
    
    PROCEDURE AD_PRODUCTOS (xidProducto IN NUMBER, xmodeloProducto IN NUMBER, xdescripcionProducto IN VARCHAR, xprecio IN NUMBER, xtipoProducto IN VARCHAR, xinstruccionUso IN VARCHAR, xnombreProducto IN VARCHAR, xstock IN NUMBER, xestado IN VARCHAR, xidInventario IN NUMBER);
    PROCEDURE MOD_PRODUCTOS (xidProducto IN NUMBER, xdescripcionProducto IN VARCHAR, xprecio IN NUMBER, xinstruccionUso IN VARCHAR,  xstock IN NUMBER, xestado IN VARCHAR);
    FUNCTION CO_PRODUCTOS (xidProducto IN NUMBER) RETURN SYS_REFCURSOR;
    PROCEDURE EL_PRODUCTOS (xidProducto IN NUMBER) ;
    
    PROCEDURE AD_INSUMOS(xcodigo IN NUMBER, xnombreClinico IN VARCHAR, xcaducidad IN VARCHAR, xloteFabricante IN NUMBER, xdescripcion IN VARCHAR, xclasificacion IN VARCHAR, xidInventario IN NUMBER);
    PROCEDURE MOD_INSUMOS (xcodigo IN NUMBER, xdescripcion IN VARCHAR, xclasificacion IN VARCHAR);
    FUNCTION  CO_INSUMOS (xcodigo IN NUMBER)RETURN SYS_REFCURSOR;
    PROCEDURE EL_INSUMOS(xcodigo IN NUMBER);
    
    FUNCTION CO_MATER_ODONT(xidProducto IN NUMBER, xtipoProducto IN VARCHAR, xnombreProducto IN VARCHAR, xprecio IN NUMBER, xnombreProveedor IN VARCHAR, xunidadprecio IN NUMBER,stock IN NUMBER) RETURN SYS_REFCURSOR;
    FUNCTION CO_INSUMOS_PRODUCTOS (xidProducto IN NUMBER,xnombreProducto IN VARCHAR,xstock IN NUMBER,  xidInventario IN NUMBER,xcodigo IN NUMBER,xnombreClinico IN VARCHAR, xtotalInventario IN NUMBER) RETURN SYS_REFCURSOR;
    FUNCTION CO_COSTOS(ubicacion IN VARCHAR, xnombreProducto IN VARCHAR,xnombreProveedor IN VARCHAR ,xunidadPrecio IN NUMBER,cantidadad IN NUMBER, xfecha IN DATE, PRECIO IN NUMBER, stock IN NUMBER, estado IN VARCHAR ) RETURN SYS_REFCURSOR;
    
END PC_PROVEEDORES;

--------------------------------------------------------------------------------
--------------------------------------------------------------------------------

