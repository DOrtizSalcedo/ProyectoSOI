
CREATE OR REPLACE PACKAGE BODY PC_PACIENTES IS

    PROCEDURE AD_PACIENTES(xNombre IN VARCHAR, xapellido IN VARCHAR, xcedulaPaciente IN NUMBER, xtelefono IN NUMBER, xcorreo IN VARCHAR, xidPaciente IN VARCHAR, cedulaOdontologo IN NUMBER) IS
    BEGIN
        IF xcedulaPaciente IS NULL  THEN
            RAISE_APPLICATION_ERROR(-20011, 'la cedula es un campo obligatorio');
        END IF;
        IF  xidPaciente IS NULL  THEN
            RAISE_APPLICATION_ERROR(-20012, 'El ID es un campo obligatorio');
        END IF;
        
        INSERT INTO PACIENTES (nombre, apellido, cedulaPaciente, telefono, correo, idPaciente)
        VALUES (xnombre, xapellido, xcedulaPaciente, xtelefono, xcorreo, xidPaciente);
        COMMIT;
    EXCEPTION 
        WHEN OTHERS THEN 
            ROLLBACK;
            IF SQLCODE = -20011 OR SQLCODE = -20012 THEN
                RAISE;
            ELSE
                RAISE_APPLICATION_ERROR(-20001, 'Error al insertar en FACTURAS: ' || SQLERRM);  
            END IF;
    END; 
    ---------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------
    PROCEDURE MOD_PACIENTES(xtelefono IN Number, xcorreo IN VARCHAR, xcedulaPaciente IN NUMBER) IS v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM PACIENTES WHERE cedulaPaciente = xcedulaPaciente;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20020, 'El paciente no existe');
        END IF;
        
        UPDATE PACIENTES SET telefono = xtelefono, correo= xcorreo WHERE cedulaPaciente= xcedulaPaciente;
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN 
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20002, 'Error al actualizar en pacientes');  
    END;
   
    ----------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------
    
    FUNCTION CO_PACIENTES(xidPaciente IN NUMBER) RETURN SYS_REFCURSOR IS c_pacientes SYS_REFCURSOR;
    BEGIN
        OPEN c_pacientes FOR
            SELECT * FROM PACIENTES
            WHERE idPaciente = XidPaciente;
        RETURN c_pacientes;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20004, 'Error al consultar paciente: ' || SQLERRM);
    END CO_PACIENTES;
    
    ----------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------
    FUNCTION CO_PACIENTES_NUEVOS(cedulaPaciente IN NUMBER, nombre IN VARCHAR, apellido IN VARCHAR) RETURN SYS_REFCURSOR IS c_pacientes SYS_REFCURSOR;
    BEGIN
        OPEN c_pacientes FOR
            SELECT 
                p.cedulaPaciente,
                p.nombre,
                p.apellido,
                p.telefono,
                p.correo,
                MIN(dhc.fechaIngreso) AS fecha_ingreso
            FROM 
                PACIENTES p
                JOIN HISTORIASCLINICAS hc ON p.idPaciente = hc.idPaciente
                JOIN DETALLESHISTORIACLINICA dhc ON hc.idHistoriaClinica = dhc.idHistoriaClinica
            WHERE 
                EXTRACT(MONTH FROM dhc.fechaIngreso) = EXTRACT(MONTH FROM SYSDATE)
                AND EXTRACT(YEAR FROM dhc.fechaIngreso) = EXTRACT(YEAR FROM SYSDATE)
            GROUP BY 
                p.cedulaPaciente, p.nombre, p.apellido, p.telefono, p.correo
            ORDER BY 
                fecha_ingreso DESC;
        
        RETURN c_pacientes;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20031, 'Error al consultar pacientes nuevos: ' || SQLERRM);
    END CO_PACIENTES_NUEVOS;

    ----------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------
    
    -- Procedimiento para agregar calificaciones
    PROCEDURE AD_CALIFICACIONES(xcedulaPaciente IN NUMBER, xidCita IN NUMBER, xpuntuacion IN NUMBER, xcomentario IN VARCHAR, xidCalificacion IN VARCHAR, xaspectoConsiderar IN VARCHAR) IS
    BEGIN
        IF xcedulaPaciente IS NULL  THEN
            RAISE_APPLICATION_ERROR(-20013, 'La cedula es un campo obligatorio');
        END IF;
        IF  xidCita IS NULL  THEN
            RAISE_APPLICATION_ERROR(-20014, 'El ID de la cita es un campo obligatorio');
        END IF;
        IF  xidCalificacion IS NULL  THEN
            RAISE_APPLICATION_ERROR(-20015, 'El ID de la calificacion es un campo obligatorio');
        END IF;
        
        INSERT INTO CALIFICACIONES (cedulaPaciente, idCita, puntuacion, comentario, idCalificacion, aspectoConsiderar)
        VALUES (xcedulaPaciente, xidCita, xpuntuacion, xcomentario, xidCalificacion, xaspectoConsiderar);
        COMMIT;
    EXCEPTION 
        WHEN OTHERS THEN 
            ROLLBACK;
            IF SQLCODE = -20015 OR SQLCODE = -20013 OR SQLCODE =-20014 THEN
                RAISE;
            ELSE
                RAISE_APPLICATION_ERROR(-20001, 'Error al insertar en FACTURAS: ' || SQLERRM);  
            END IF;

    END AD_CALIFICACIONES;
     ----------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------
    
  
    PROCEDURE MOD_CALIFICACIONES(xidCalificacion IN VARCHAR, xpuntuacion IN NUMBER, xcomentario IN VARCHAR, xaspectoConsiderar IN VARCHAR) IS v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM CALIFICACIONES WHERE idCalificacion = xidCalificacion;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20016, 'La calificacion no existe');
        END IF;
        
        UPDATE CALIFICACIONES SET puntuacion = xpuntuacion, comentario = xcomentario, aspectoConsiderar = xaspectoConsiderar WHERE idCalificacion = xidCalificacion;
      
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20016 THEN
                RAISE;
            ELSE
                RAISE_APPLICATION_ERROR(-20008, 'Error al modificar calificación: ' || SQLERRM);
            END IF;
    END MOD_CALIFICACIONES;
    ----------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------
       
    -- Procedimiento para eliminar calificaciones
    PROCEDURE EL_CALIFICACIONES(xidCalificacion IN VARCHAR) IS v_count NUMBER;
    BEGIN
        -- Validar existencia del registro
        SELECT COUNT(*) INTO v_count FROM CALIFICACIONES WHERE idCalificacion = xidCalificacion;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20017, 'El registro en calificaciones no existe');
        END IF;
        
        DELETE FROM CALIFICACIONES WHERE idCalificacion = xidCalificacion;
        
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20017 THEN
                RAISE;
            ELSE
                RAISE_APPLICATION_ERROR(-20010, 'Error al eliminar calificaciones: ' || SQLERRM);
            END IF;
    END EL_CALIFICACIONES;
    
    ----------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------
     
    -- Función para consultar calificaciones por ID
    FUNCTION CO_CALIFICACIONES(xidCalificacion IN VARCHAR) RETURN SYS_REFCURSOR IS c_calificaciones SYS_REFCURSOR;
    BEGIN
        OPEN c_calificaciones FOR
            SELECT * 
            FROM CALIFICACIONES
            WHERE idCalificacion = xidCalificacion;
        RETURN c_calificaciones;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20021, 'Error al consultar calificación: ' || SQLERRM);
    END CO_CALIFICACIONES;
    ----------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------
        
    -- Función para consultar calificaciones en el aspecto odontologos
    FUNCTION CO_CALIFICACIONES_PACIENTES( xaspectadoConsidear IN VARCHAR) RETURN SYS_REFCURSOR IS c_calificacionesPacientes SYS_REFCURSOR;
    BEGIN
        OPEN c_calificacionesPacientes FOR
            SELECT CALIFICACIONES.puntuacion, CALIFICACIONES.comentario, CALIFICACIONES.aspectoConsiderar, CALIFICACIONES.cedulaPaciente
            FROM CALIFICACIONES
            WHERE aspectoConsiderar = xaspectadoConsidear;
        RETURN c_calificacionesPacientes;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20020, 'Error al consultar calificaciones de paciente: ' || SQLERRM);
    END CO_CALIFICACIONES_PACIENTES;
    
END PC_PACIENTES;
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE OR REPLACE PACKAGE BODY PC_CITAS IS

    -- Procedimiento para agregar citas
    PROCEDURE AD_CITAS(xfecha IN DATE, xhora IN TIMESTAMP, xmotivoConsulta IN VARCHAR, xodontologo IN VARCHAR, xsede IN VARCHAR, xidCita IN NUMBER,xcedulaPaciente IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Validar campos obligatorios
        IF xfecha IS NULL OR xhora IS NULL THEN
            RAISE_APPLICATION_ERROR(-20040, 'La fecha y hora son obligatorias');
        END IF;
        IF xidCita IS NULL THEN
            RAISE_APPLICATION_ERROR(-20041, 'El ID de cita es obligatorio');
        END IF;
        -- Verificar si la cita ya existe
        SELECT COUNT(*) INTO v_count FROM CITAS WHERE idCita = xidCita;
        IF v_count > 0 THEN
            RAISE_APPLICATION_ERROR(-20042, 'La cita ya existe');
        END IF;
    
        INSERT INTO CITAS (fecha, hora, motivoConsulta, odontologo, sede, idCita,cedulaPaciente)
        VALUES (xfecha, xhora, xmotivoConsulta, xodontologo, xsede, xidCita,xcedulaPaciente);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20042 OR SQLCODE = -20041 OR SQLCODE = -20040 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20043, 'Error al agregar cita ');
            END IF;
    END AD_CITAS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE MOD_CITAS(xfecha IN DATE, xhora IN TIMESTAMP,xidCita IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia de la cita
        SELECT COUNT(*) INTO v_count FROM CITAS WHERE idCita = xidCita;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20044, 'La cita no existe');
        END IF;
    
        UPDATE CITAS SET fecha = xfecha, hora = xhora WHERE idCita = xidCita; 
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20044 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20045, 'Error al modificar cita: ' || SQLERRM);
            END IF;
    END MOD_CITAS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_CITAS(xidCita IN NUMBER) RETURN SYS_REFCURSOR IS c_citas SYS_REFCURSOR;
    BEGIN
        OPEN c_citas FOR
            SELECT * 
            FROM CITAS
            WHERE idCita= xidCita;
        RETURN c_citas;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20046, 'Error al consultar citas: ' || SQLERRM);
    END CO_CITAS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE EL_CITAS(xidCita IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia de la cita
        SELECT COUNT(*) INTO v_count FROM CITAS WHERE idCita = xidCita;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20047, 'La cita no existe');
        END IF;
        -- Eliminar primero los detalles de la cita
        DELETE FROM DETALLESCITA WHERE idCita = xidCita;
        
        DELETE FROM CITAS WHERE idCita = xidCita;
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20047 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20048, 'Error al eliminar cita');
            END IF;
    END EL_CITAS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE AD_DETALLESCITA( xidCita IN NUMBER, xidDetalleCita IN NUMBER, xestado IN VARCHAR, xdescripcionCita IN VARCHAR, xidPago IN NUMBER, xcedulaPaciente IN NUMBER) IS v_cita_exists NUMBER;
    BEGIN
        -- Validar campos obligatorios
        IF xidCita IS NULL OR xidDetalleCita IS NULL THEN
            RAISE_APPLICATION_ERROR(-20049, 'ID de cita y detalle son obligatorios');
        END IF;
        -- Verificar existencia de la cita
        SELECT COUNT(*) INTO v_cita_exists FROM CITAS WHERE idCita = xidCita;
        IF v_cita_exists = 0 THEN
            RAISE_APPLICATION_ERROR(-20050, 'La cita no existe');
        END IF;
        
        INSERT INTO DETALLESCITA (idCita, idDetalleCita, estado, descripcionCita, idPago, cedulaPaciente)
        VALUES (xidCita, xidDetalleCita, xestado, xdescripcionCita, xidPago, xcedulaPaciente);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20049 OR SQLCODE= -20050 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20051, 'Error al agregar detalle de cita ');
            END IF;
    END AD_DETALLESCITA;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE MOD_DETALLESCITA(xidCita IN NUMBER, xestado IN VARCHAR, xdescripcionCita IN VARCHAR) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del detalle
        SELECT COUNT(*) INTO v_count FROM DETALLESCITA WHERE idCita = xidCita;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20052, 'El detalle de cita no existe');
        END IF;

        UPDATE DETALLESCITA SET estado = xestado, descripcionCita = xdescripcionCita WHERE idCita = xidCita;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20052 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20053, 'Error al modificar detalle de cita');
            END IF;
    END MOD_DETALLESCITA;
    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_DETALLESCITA(xidDetalleCita IN NUMBER) RETURN SYS_REFCURSOR IS c_detalles SYS_REFCURSOR;
    BEGIN
        OPEN c_detalles FOR
            SELECT * FROM DETALLESCITA
            WHERE idDetalleCita = xidDetalleCita;
        RETURN c_detalles;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20054, 'Error al consultar detalles de cita: ' || SQLERRM);
    END CO_DETALLESCITA;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE EL_DETALLESCITA(xidDetalleCita IN NUMBER) IS
        v_count NUMBER;
    BEGIN
        -- Verificar existencia del detalle
        SELECT COUNT(*) INTO v_count FROM DETALLESCITA WHERE idDetalleCita = xidDetalleCita;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20055, 'El detalle de cita no existe');
        END IF;
    
        DELETE FROM DETALLESCITA WHERE idDetalleCita = xidDetalleCita;

        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20055 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20056, 'Error al eliminar detalle de cita: ' || SQLERRM);
            END IF;
    END EL_DETALLESCITA;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_PACIENTE_DIA(xidCita IN NUMBER, xfecha IN DATE, xhora IN TIMESTAMP, xcedulaPaciente IN NUMBER, xmotivoConsulta IN VARCHAR ) RETURN SYS_REFCURSOR IS c_pacientes SYS_REFCURSOR;
    BEGIN
        OPEN c_pacientes FOR
            SELECT PACIENTES.nombre, PACIENTES.apellido, CITAS.fecha, CITAS.hora
            FROM CITAS
            JOIN PACIENTES ON CITAS.cedulaPaciente = PACIENTES.cedulaPaciente
            WHERE CITAS.fecha = TO_DATE('2023-03-10', 'YYYY-MM-DD') AND PACIENTES.cedulaPaciente = 1001200001;

        RETURN c_pacientes;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20057, 'Error al consultar pacientes del día: ' || SQLERRM);
    END CO_PACIENTE_DIA;

END PC_CITAS;


--------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------

CREATE OR REPLACE PACKAGE BODY PC_ODONTOLOGOS IS

    -- Procedimiento para agregar odontólogos
    PROCEDURE AD_ODONTOLOGOS(xnombre IN VARCHAR, xapellido IN VARCHAR, xespecialidad IN VARCHAR, xcedulaOdontologo IN NUMBER, xtarjetaProfesional IN NUMBER,xidConsultorio IN NUMBER) IS
    BEGIN
        IF xcedulaOdontologo IS NULL THEN
            RAISE_APPLICATION_ERROR(-20060, 'La cédula del odontólogo es obligatoria');
        END IF;
        
        INSERT INTO ODONTOLOGOS (nombre, apellido, especialidad, cedulaOdontologo, tarjetaProfesional,idConsultorio)
        VALUES (xnombre, xapellido, xespecialidad, xcedulaOdontologo, xtarjetaProfesional,xidConsultorio);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20060 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20061, 'Error al agregar odontólogo: ' || SQLERRM);
            END IF;
    END AD_ODONTOLOGOS;

   --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE MOD_CODONTOLOGOS(xespecialidad IN VARCHAR,xcedulaOdontologo IN NUMBER) IS v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM ODONTOLOGOS WHERE cedulaOdontologo = xcedulaOdontologo;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20062, 'El odontólogo no existe');
        END IF;
        
        UPDATE ODONTOLOGOS SET especialidad = xespecialidad WHERE cedulaOdontologo = xcedulaOdontologo;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20062 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20063, 'Error al modificar odontólogo: ' || SQLERRM);
            END IF;
    END MOD_CODONTOLOGOS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_CODONTOLOGOS(xnombre IN VARCHAR, xapellido IN VARCHAR, xespecialidad IN VARCHAR, xcedulaOdontologo IN NUMBER, xtarjetaProfesional IN NUMBER) RETURN SYS_REFCURSOR IS c_odontologos SYS_REFCURSOR;
    BEGIN
        OPEN c_odontologos FOR
            SELECT * 
            FROM ODONTOLOGOS
            WHERE cedulaOdontologo = xcedulaOdontologo;  
        RETURN c_odontologos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20064, 'Error al consultar odontólogos: ' || SQLERRM);
    END CO_CODONTOLOGOS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE EL_ODONTOLOGOS(xespecialidad IN VARCHAR,xcedulaOdontologo IN NUMBER) IS v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM ODONTOLOGOS WHERE cedulaOdontologo = xcedulaOdontologo;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20065, 'El odontólogo no existe');
        END IF;
        
        DELETE FROM ODONTOLOGOS WHERE cedulaOdontologo = xcedulaOdontologo;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20065 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20066, 'Error al eliminar odontólogo: ' || SQLERRM);
            END IF;
    END EL_ODONTOLOGOS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE AD_CONSULTORIOS(xidConsultorio IN VARCHAR, xcapacidad IN VARCHAR, xestado IN VARCHAR) IS
    BEGIN
        IF xidConsultorio IS NULL THEN
            RAISE_APPLICATION_ERROR(-20067, 'El ID del consultorio es obligatorio');
        END IF;
        
        INSERT INTO CONSULTORIOS (idConsultorio, capacidad, estado)
        VALUES (xidConsultorio, xcapacidad, xestado);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20067 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20068, 'Error al agregar consultorio: ' || SQLERRM);
            END IF;
    END AD_CONSULTORIOS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE MOD_CONSULTORIOS(xidConsultorio IN VARCHAR, xestado IN VARCHAR) IS v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM CONSULTORIOS WHERE idConsultorio = xidConsultorio;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20069, 'El consultorio no existe');
        END IF;
        
        UPDATE CONSULTORIOS 
        SET estado = xestado
        WHERE idConsultorio = xidConsultorio;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20069 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20070, 'Error al modificar consultorio: ' || SQLERRM);
            END IF;
    END MOD_CONSULTORIOS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_CONSULTORIOS(xidConsultorio IN VARCHAR ) RETURN SYS_REFCURSOR IS c_consultorios SYS_REFCURSOR;
    BEGIN
        OPEN c_consultorios FOR
            SELECT * FROM CONSULTORIOS
            WHERE (xidConsultorio IS NULL OR idConsultorio = xidConsultorio);
            
        RETURN c_consultorios;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20071, 'Error al consultar consultorios: ' || SQLERRM);
    END CO_CONSULTORIOS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE EL_CONSULTORIOS(xidConsultorio IN VARCHAR) IS v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM CONSULTORIOS WHERE idConsultorio = xidConsultorio;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20072, 'El consultorio no existe');
        END IF;
        
        DELETE FROM CONSULTORIOS WHERE idConsultorio = xidConsultorio;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20072 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20073, 'Error al eliminar consultorio: ' || SQLERRM);
            END IF;
    END EL_CONSULTORIOS;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE AD_PERSONAL(xdepartamento IN VARCHAR, xfechaContratacion IN DATE, xestado IN VARCHAR, xsalario IN NUMBER, xidHojaDeVida IN NUMBER, xcargo IN VARCHAR, xcedulaPersonal IN NUMBER) IS
    BEGIN
        IF xcedulaPersonal IS NULL THEN
            RAISE_APPLICATION_ERROR(-20074, 'La cédula del personal es obligatoria');
        END IF;
        
        INSERT INTO PERSONAL (departamento, fechaContratacion, estado, salario, idHojaDeVida, cargo, cedulaPersonal)
        VALUES (xdepartamento, xfechaContratacion, xestado, xsalario, xidHojaDeVida, xcargo, xcedulaPersonal);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20074 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20075, 'Error al agregar personal: ' || SQLERRM);
            END IF;
    END AD_PERSONAL;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE MOD_PERSONAL(xdepartamento IN VARCHAR, xestado IN VARCHAR, xsalario IN NUMBER, xidHojaDeVida IN NUMBER,xcedulaPersonal IN NUMBER) IS v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM PERSONAL WHERE cedulaPersonal = xcedulaPersonal;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20076, 'El personal no existe');
        END IF;
        
        UPDATE PERSONAL SET departamento = xdepartamento,estado = xestado,salario = xsalario,idHojaDeVida = xidHojaDeVida WHERE cedulaPersonal = xcedulaPersonal; 
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20076 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20077, 'Error al modificar personal: ' || SQLERRM);
            END IF;
    END MOD_PERSONAL;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_PERSONAL(xidHojaDeVida IN NUMBER ) RETURN SYS_REFCURSOR IS c_personal SYS_REFCURSOR;
    BEGIN
        OPEN c_personal FOR
            SELECT * FROM PERSONAL
            WHERE (xidHojaDeVida IS NULL OR idHojaDeVida = xidHojaDeVida);
            
        RETURN c_personal;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20078, 'Error al consultar personal: ' || SQLERRM);
    END CO_PERSONAL;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE AD_OTROSPERSONAL(xdepartamento IN VARCHAR, xcargo IN VARCHAR, xtipoDeContrato IN VARCHAR, xcedulaPersonal IN NUMBER, xidOtrosPersonal IN NUMBER, xnombre IN VARCHAR) IS
    BEGIN
        IF xcedulaPersonal IS NULL THEN
            RAISE_APPLICATION_ERROR(-20079, 'La cédula del personal es obligatoria');
        END IF;
        
        INSERT INTO OTROSPERSONAL (departamento, cargo, tipoDeContrato, cedulaPersonal, idOtrosPersonal, nombre)
        VALUES (xdepartamento, xcargo, xtipoDeContrato, xcedulaPersonal, xidOtrosPersonal, xnombre);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20079 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20080, 'Error al agregar otro personal: ' || SQLERRM);
            END IF;
    END AD_OTROSPERSONAL;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE MOD_OTROSPERSONAL(xdepartamento IN VARCHAR, xcargo IN VARCHAR, xidOtrosPersonal IN NUMBER,xcedulaPersonal IN NUMBER) IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM OTROSPERSONAL 
        WHERE idOtrosPersonal = xidOtrosPersonal AND cedulaPersonal = xcedulaPersonal;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20081, 'El registro de otro personal no existe');
        END IF;
        
        UPDATE OTROSPERSONAL SET departamento = xdepartamento, cargo = xcargo WHERE idOtrosPersonal = xidOtrosPersonal AND cedulaPersonal = xcedulaPersonal;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20081 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20082, 'Error al modificar otro personal: ' || SQLERRM);
            END IF;
    END MOD_OTROSPERSONAL;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_OTROSPERSONAL( xidOtrosPersonal IN NUMBER) RETURN SYS_REFCURSOR IS c_otros_personal SYS_REFCURSOR;
    BEGIN
        OPEN c_otros_personal FOR
            SELECT * FROM OTROSPERSONAL
            WHERE idOtrosPersonal = xidOtrosPersonal;   
        RETURN c_otros_personal;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20083, 'Error al consultar otro personal: ' || SQLERRM);
    END CO_OTROSPERSONAL;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE AD_HOJASDEVIDA(xhabilidades IN VARCHAR, xnivelEducacion IN VARCHAR, xcertificaciones IN VARCHAR, xreferencias IN VARCHAR, xfoto IN VARCHAR, xcorreo IN VARCHAR, xidHojaDeVida IN NUMBER, xexperienciaLaboral IN VARCHAR, xresumenProfesional IN VARCHAR) IS
    BEGIN
        IF xidHojaDeVida IS NULL THEN
            RAISE_APPLICATION_ERROR(-20084, 'El ID de la hoja de vida es obligatorio');
        END IF;
        
        INSERT INTO HOJASDEVIDA (habilidades, nivelEducacion, certificaciones, referencias, foto, correo, idHojaDeVida, experienciaLaboral, resumenProfesional)
        VALUES (xhabilidades, xnivelEducacion, xcertificaciones, xreferencias, xfoto, xcorreo, xidHojaDeVida, xexperienciaLaboral, xresumenProfesional);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20084 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20085, 'Error al agregar hoja de vida: ' || SQLERRM);
            END IF;
    END AD_HOJASDEVIDA;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    PROCEDURE MOD_HOJASDEVIDA(xhabilidades IN VARCHAR, xnivelEducacion IN VARCHAR, xcorreo IN VARCHAR,  xidHojaDeVida IN NUMBER) IS v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM HOJASDEVIDA WHERE idHojaDeVida = xidHojaDeVida;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20086, 'La hoja de vida no existe');
        END IF;
        
        UPDATE HOJASDEVIDA SET habilidades = xhabilidades,nivelEducacion = xnivelEducacion,correo = xcorreo WHERE idHojaDeVida = xidHojaDeVida;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20086 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20087, 'Error al modificar hoja de vida: ' || SQLERRM);
            END IF;
    END MOD_HOJASDEVIDA;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_HOJASDEVIDA(xidHojaDeVida IN NUMBER) RETURN SYS_REFCURSOR IS c_hojas_vida SYS_REFCURSOR;
    BEGIN
        OPEN c_hojas_vida FOR
            SELECT * FROM HOJASDEVIDA
            WHERE  idHojaDeVida = xidHojaDeVida;
        RETURN c_hojas_vida;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20088, 'Error al consultar hojas de vida: ' || SQLERRM);
    END CO_HOJASDEVIDA;

    --------------------------------------------------------------------------------------------
    --------------------------------------------------------------------------------------------
    FUNCTION CO_ODONTOLOGOS_DISPONIBLES( xestado IN VARCHAR) RETURN SYS_REFCURSOR IS c_odontologos SYS_REFCURSOR;
    BEGIN
        OPEN c_odontologos FOR
            SELECT CONSULTORIOS.idConsultorio, ODONTOLOGOS.nombre, ODONTOLOGOS.apellido, CONSULTORIOS.estado, PACIENTES.nombre, PACIENTES.apellido, CITAS.fecha, CITAS.hora
            FROM CONSULTORIOS
            JOIN ODONTOLOGOS ON CONSULTORIOS.idConsultorio = ODONTOLOGOS.idConsultorio
            JOIN PACIENTES ON ODONTOLOGOS.cedulaOdontologo = PACIENTES.cedulaOdontologo
            JOIN CITAS ON  PACIENTES.cedulaPaciente = CITAS.cedulaPaciente
            WHERE CONSULTORIOS.estado = xestado;
        RETURN c_odontologos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20089, 'Error al consultar odontólogos disponibles: ' || SQLERRM);
    END CO_ODONTOLOGOS_DISPONIBLES;

END PC_ODONTOLOGOS;

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE BODY PC_PAGOS IS

    -- Procedimiento para agregar pagos
    PROCEDURE AD_PAGOS(xidPago IN NUMBER, xidCita IN NUMBER, xfechaPago IN DATE, xcorreoPaciente IN VARCHAR, xcedulaPaciente IN NUMBER, xmonto IN NUMBER, xmotivoPago IN VARCHAR, xnumeroFacturaElectronica IN NUMBER, xnumeroFacturaConsultorio IN NUMBER) IS
    BEGIN
        -- Validar campos obligatorios
        IF xidPago IS NULL THEN
            RAISE_APPLICATION_ERROR(-20200, 'El ID de pago es obligatorio');
        END IF;
        
        INSERT INTO PAGOS (idPago, idCita, fechaPago, correoPaciente, cedulaPaciente, monto, motivoPago, numeroFacturaElectronica, numeroFacturaConsultorio)
        VALUES (xidPago, xidCita, xfechaPago, xcorreoPaciente, xcedulaPaciente, xmonto, xmotivoPago, xnumeroFacturaElectronica, xnumeroFacturaConsultorio);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20200 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20201, 'Error al agregar pago ');
            END IF;
    END AD_PAGOS;

    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    PROCEDURE MOD_PAGOS(xFecha IN DATE,xidPago IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del pago
        SELECT COUNT(*) INTO v_count FROM PAGOS WHERE idPago = xidPago;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20202, 'El pago no existe');
        END IF;
        
        UPDATE PAGOS SET fechaPago = xFecha WHERE idPago = xidPago;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20202 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20203, 'Error al modificar pago.');
            END IF;
    END MOD_PAGOS;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    -- Función para consultar pagos
    FUNCTION CO_PAGOS(xidPago IN NUMBER) RETURN SYS_REFCURSOR IS c_pagos SYS_REFCURSOR;
    BEGIN
        OPEN c_pagos FOR
            SELECT * 
            FROM PAGOS
            WHERE idPago = xidPago;
        RETURN c_pagos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20204, 'Error al consultar pagos.');
    END CO_PAGOS;

    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    PROCEDURE AD_METODOSDEPAGO(xtipoMetodoPago IN VARCHAR, xaseguradora IN VARCHAR,  xidMetodoDePago IN NUMBER,  xidSeguro IN NUMBER, xidPago IN NUMBER) IS
    BEGIN
        -- Validar campos obligatorios
        IF xidMetodoDePago IS NULL OR xidPago IS NULL THEN
            RAISE_APPLICATION_ERROR(-20205, 'ID de método de pago y pago son obligatorios');
        END IF;
        
        INSERT INTO METODOSDEPAGO (tipoMetodoPago, aseguradora, idMetodoDePago, idPago, idSeguro) 
        VALUES (xtipoMetodoPago, xaseguradora,  xidMetodoDePago,  xidPago,  xidSeguro);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20205 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20206, 'Error al agregar método de pago');
            END IF;
    END AD_METODOSDEPAGO;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    
    PROCEDURE MOD_METODOSDEPAGO(xtipoMetodoPago IN VARCHAR,xidMetodoDePago IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del método de pago
        SELECT COUNT(*) INTO v_count 
        FROM METODOSDEPAGO 
        WHERE idMetodoDePago = xidMetodoDePago;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20207, 'El método de pago no existe');
        END IF;
        
        UPDATE METODOSDEPAGO SET tipoMetodoPago = xtipoMetodoPago WHERE idMetodoDePago = xidMetodoDePago;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20207 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20208, 'Error al modificar método de pago. ');
            END IF;
    END MOD_METODOSDEPAGO;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    
    -- Función para consultar métodos de pago
    FUNCTION CO_METODOSDEPAGO(xidMetodoDePago IN NUMBER) RETURN SYS_REFCURSOR IS c_metodos SYS_REFCURSOR;
    BEGIN
        OPEN c_metodos FOR
            SELECT * 
            FROM METODOSDEPAGO
            WHERE idMetodoDePago = xidMetodoDePago;
        RETURN c_metodos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20209, 'Error al consultar métodos de pago: ' || SQLERRM);
    END CO_METODOSDEPAGO;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    -- Procedimiento para agregar seguros
    PROCEDURE AD_SEGUROS(xidSeguro IN NUMBER,xaseguradora IN VARCHAR, xplann IN VARCHAR, xtelefonoAseguradora IN NUMBER, xcorreoAseguradora IN VARCHAR) IS
    BEGIN
        -- Validar campos obligatorios
        IF xidSeguro IS NULL THEN
            RAISE_APPLICATION_ERROR(-20210, 'El ID de seguro es obligatorio');
        END IF;
        
        INSERT INTO SEGUROS (idSeguro, aseguradora, plann, telefonoAseguradora, correoAseguradora)
        VALUES ( xidSeguro,  xaseguradora,  xplann, xtelefonoAseguradora, xcorreoAseguradora);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20210 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20211, 'Error al agregar seguro ');
            END IF;
    END AD_SEGUROS;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    -- Procedimiento para modificar seguros
    PROCEDURE MOD_SEGUROS(xidSeguro IN NUMBER, xplann IN VARCHAR, xtelefonoAseguradora IN NUMBER, xcorreoAseguradora IN VARCHAR) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del seguro
        SELECT COUNT(*) INTO v_count 
        FROM SEGUROS 
        WHERE idSeguro = xidSeguro;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20212, 'El seguro no existe');
        END IF;
        
        UPDATE SEGUROS SET plann = xplann ,telefonoAseguradora = xtelefonoAseguradora,correoAseguradora = xcorreoAseguradora WHERE idSeguro = xidSeguro;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20212 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20213, 'Error al modificar seguro');
            END IF;
    END MOD_SEGUROS;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    -- Función para consultar seguros
    FUNCTION CO_SEGUROS(xidSeguro IN NUMBER) RETURN SYS_REFCURSOR IS c_seguros SYS_REFCURSOR;
    BEGIN
        OPEN c_seguros FOR
            SELECT * 
            FROM SEGUROS
            WHERE  idSeguro = xidSeguro; 
        RETURN c_seguros;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20214, 'Error al consultar seguros ');
    END CO_SEGUROS;
    ---------------------------------------------------------------------------
    ---------------------------------------------------------------------------

    -- Función para consultar pagos de paciente
    FUNCTION CO_PAGO_PACIENTE(xnombre IN VARCHAR,xapellido IN VARCHAR, xcedulaPaciente IN NUMBER, xidPago IN NUMBER, xfechaPago IN DATE, xidMetodoDePago IN NUMBER, fecha IN DATE, monto IN NUMBER, fechaPago IN NUMBER) RETURN SYS_REFCURSOR IS
        c_pagos SYS_REFCURSOR;
    BEGIN
        OPEN c_pagos FOR
            SELECT PACIENTES.nombre, PACIENTES.apellido, CITAS.fecha AS fecha_Cita, PAGOS.monto, PAGOS.fechaPago AS fecha_pago
            FROM PAGOS
            JOIN PACIENTES ON PAGOS.cedulaPaciente = PACIENTES.cedulaPaciente
            JOIN CITAS ON CITAS.cedulaPaciente = PAGOS.cedulaPaciente
            WHERE PACIENTES.nombre = 'Luis';        
        RETURN c_pagos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20215, 'Error al consultar pagos de paciente ' );
    END CO_PAGO_PACIENTE;

    -- Función para consultar rentabilidad por tratamiento
    FUNCTION CO_RENT_TRAT(xidPago IN NUMBER , xfechaPago IN DATE, xtratamiento IN VARCHAR ) RETURN SYS_REFCURSOR IS c_rentabilidad SYS_REFCURSOR;
    BEGIN
        OPEN c_rentabilidad FOR
            SELECT 
                h.tratamiento,
                SUM(p.monto) AS total_recaudado,
                COUNT(*) AS cantidad_pagos,
                MAX(p.fechaPago) AS ultima_fecha_pago
            FROM 
                HISTORIASCLINICAS h
                JOIN PACIENTES pa ON h.idPaciente = pa.idPaciente
                JOIN PAGOS p ON pa.correo = p.correoPaciente
            WHERE 
                (xidPago IS NULL OR p.idPago = xidPago)
                AND (xfechaPago IS NULL OR p.fechaPago = xfechaPago)
                AND (xtratamiento IS NULL OR h.tratamiento = xtratamiento)
            GROUP BY 
                h.tratamiento
            ORDER BY 
                total_recaudado DESC;
                
        RETURN c_rentabilidad;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20216, 'Error al consultar rentabilidad por tratamiento: ' || SQLERRM);
    END CO_RENT_TRAT;

    -- Función para consultar saldos de cuentas
    FUNCTION CO_SALD_CUENTAS(xidPago IN NUMBER , xfechaPago IN DATE , xidMetodoDePago IN NUMBER, xefectivo IN NUMBER, xtarjetaCredito IN NUMBER, xtarjetaDebito IN NUMBER, xaseguradora IN VARCHAR) RETURN SYS_REFCURSOR IS c_saldos SYS_REFCURSOR;
    BEGIN
        OPEN c_saldos FOR
            SELECT 
                mp.tipoMetodoPago,
                mp.aseguradora,
                SUM(p.monto) AS total,
                COUNT(*) AS cantidad_pagos
            FROM 
                PAGOS p
                JOIN METODOSDEPAGO mp ON p.idPago = mp.idPago
            WHERE 
                (xidPago IS NULL OR p.idPago = xidPago)
                AND (xfechaPago IS NULL OR p.fechaPago = xfechaPago)
                AND (xidMetodoDePago IS NULL OR mp.idMetodoDePago = xidMetodoDePago)
                AND (xaseguradora IS NULL OR mp.aseguradora = xaseguradora)
            GROUP BY 
                mp.tipoMetodoPago, mp.aseguradora
            ORDER BY 
                total DESC;
                
        RETURN c_saldos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20217, 'Error al consultar saldos de cuentas: ' || SQLERRM);
    END CO_SALD_CUENTAS;

END PC_PAGOS;
---------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE BODY PC_HISTORIASCLINICAS IS

    -- Procedimiento para agregar historias clínicas
    PROCEDURE AD_HISTORIASCLINICAS(xidPaciente IN VARCHAR, xtratamiento IN VARCHAR, xarchivoAdjunto IN VARCHAR, xdatosOdontologo IN VARCHAR, xfecha IN DATE, xidHistoriaClinica IN NUMBER) IS
    BEGIN
        -- Validar campos obligatorios
        IF xidPaciente IS NULL THEN
            RAISE_APPLICATION_ERROR(-20100, 'El ID del paciente es obligatorio');
        END IF;
        
        IF xidHistoriaClinica IS NULL THEN
            RAISE_APPLICATION_ERROR(-20101, 'El ID de historia clínica es obligatorio');
        END IF;
        
        INSERT INTO HISTORIASCLINICAS (idPaciente, tratamiento, archivoAdjunto, datosOdontologo, fecha, idHistoriaClinica)
        VALUES (xidPaciente, xtratamiento,  xarchivoAdjunto,  xdatosOdontologo,  xfecha, xidHistoriaClinica);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20100 OR SQLCODE= -20101 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20102, 'Error al agregar historia clínica.');
            END IF;
    END AD_HISTORIASCLINICAS;

    ---------------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------------

    PROCEDURE MOD_HISTORIASCLINICAS(xtratamiento IN VARCHAR, xarchivoAdjunto IN VARCHAR, xdatosOdontologo IN VARCHAR,xidHistoriaClinica IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia de la historia clínica
        SELECT COUNT(*) INTO v_count 
        FROM HISTORIASCLINICAS 
        WHERE idHistoriaClinica = xidHistoriaClinica;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20103, 'La historia clínica no existe');
        END IF;
        
        UPDATE HISTORIASCLINICAS SET tratamiento = xtratamiento,archivoAdjunto = xarchivoAdjunto,datosOdontologo = xdatosOdontologo
        WHERE idHistoriaClinica = xidHistoriaClinica;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20103 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20104, 'Error al modificar historia clínica');
            END IF;
    END MOD_HISTORIASCLINICAS;

    ---------------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------------

    FUNCTION CO_HISTORIASCLINICAS(xidHistoriaClinica IN NUMBER) RETURN SYS_REFCURSOR IS c_historias SYS_REFCURSOR;
    BEGIN
        OPEN c_historias FOR
            SELECT * 
            FROM HISTORIASCLINICAS
            WHERE idHistoriaClinica = xidHistoriaClinica;

        RETURN c_historias;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20105, 'Error al consultar historias clínicas');
    END CO_HISTORIASCLINICAS;

    ---------------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------------

    PROCEDURE AD_DETALLESHISTORIACLINICA(xidTratamiento IN NUMBER, xdescripcionTratamiento IN VARCHAR, xidMedicamento IN NUMBER, xmedicamento IN VARCHAR, xdosis IN VARCHAR, xevolucionPaciente IN VARCHAR, xfechaEvolucion IN DATE, xidDetalleH IN NUMBER, xfechaIngreso IN DATE, xidHistoriaClinica IN NUMBER) IS
    BEGIN
        -- Validar campos obligatorios
        IF xidDetalleH IS NULL OR xidHistoriaClinica IS NULL THEN
            RAISE_APPLICATION_ERROR(-20106, 'ID de detalle e historia clínica son obligatorios');
        END IF;
        
        INSERT INTO DETALLESHISTORIACLINICA (idTratamiento, descripcionTratamiento, idMedicamento, medicamento, dosis, evolucionPaciente, fechaEvolucion, idDetalleH, fechaIngreso, idHistoriaClinica)
        VALUES (xidTratamiento, xdescripcionTratamiento, xidMedicamento, xmedicamento, xdosis, xevolucionPaciente, xfechaEvolucion, xidDetalleH, xfechaIngreso, xidHistoriaClinica);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20106 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20107, 'Error al agregar detalle de historia clínica');
            END IF;
    END AD_DETALLESHISTORIACLINICA;

    ---------------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------------

    PROCEDURE MOD_DETALLESHISTORIACLINICA(xidDetalleH IN NUMBER, xmedicamento IN VARCHAR, xdosis IN VARCHAR, xevolucionPaciente IN VARCHAR) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del detalle
        SELECT COUNT(*) INTO v_count 
        FROM DETALLESHISTORIACLINICA 
        WHERE idDetalleH = xidDetalleH;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20108, 'El detalle de historia clínica no existe');
        END IF;
        
        UPDATE DETALLESHISTORIACLINICA SET medicamento = xmedicamento,dosis = xdosis,evolucionPaciente = xevolucionPaciente WHERE idDetalleH = xidDetalleH;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20108 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20109, 'Error al modificar detalle de historia clínica' );
            END IF;
    END MOD_DETALLESHISTORIACLINICA;

    ---------------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------------

    FUNCTION CO_DETALLESHISTORIACLINICA(xidDetalleH IN NUMBER) RETURN SYS_REFCURSOR IS c_detalles SYS_REFCURSOR;
    BEGIN
        OPEN c_detalles FOR
            SELECT * 
            FROM DETALLESHISTORIACLINICA
            WHERE  idDetalleH = xidDetalleH;
        RETURN c_detalles;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20110, 'Error al consultar detalles de historia clínica: ');
    END CO_DETALLESHISTORIACLINICA;
    ---------------------------------------------------------------------------------------------------------
    ---------------------------------------------------------------------------------------------------------

    -- Consultar las historias clínicas de los pacientes que tienen cita el presente dia
    FUNCTION CO_ACT_HISTOCLINICAS( xfecha IN DATE) RETURN SYS_REFCURSOR IS
        c_historias SYS_REFCURSOR;
    BEGIN
        OPEN c_historias FOR
            SELECT HISTORIASCLINICAS.idHistoriaClinica, DETALLESHISTORIACLINICA.idTratamiento ,DETALLESHISTORIACLINICA.descripcionTratamiento , DETALLESHISTORIACLINICA.medicamento, DETALLESHISTORIACLINICA.evolucionPaciente, DETALLESHISTORIACLINICA.fechaIngreso
            FROM CITAS
            JOIN PACIENTES ON CITAS.cedulaPaciente  = PACIENTES.cedulaPaciente
            JOIN HISTORIASCLINICAS ON PACIENTES.idPaciente = HISTORIASCLINICAS.idPaciente
            JOIN DETALLESHISTORIACLINICA ON  HISTORIASCLINICAS.idHistoriaClinica = DETALLESHISTORIACLINICA.idHistoriaClinica
            WHERE CITAS.fecha = xfecha;
            
        RETURN c_historias;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20111, 'Error al consultar historias clínicas actuales');
    END CO_ACT_HISTOCLINICAS;

END PC_HISTORIASCLINICAS;

---------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------

CREATE OR REPLACE PACKAGE BODY PC_PROVEEDORES IS

    -- Procedimiento para agregar proveedores
    PROCEDURE AD_PROVEEDORES(xfecha IN DATE, xunidadPrecio IN NUMBER, xcantidad IN NUMBER, xnombreCliente IN VARCHAR, xidProveedor IN NUMBER, xnombreProveedor IN VARCHAR,xidconsultorio IN NUMBER) IS
    BEGIN
        -- Validar campos obligatorios
        IF xidProveedor IS NULL THEN
            RAISE_APPLICATION_ERROR(-20300, 'El ID del proveedor es obligatorio');
        END IF;
        
        IF xnombreProveedor IS NULL THEN
            RAISE_APPLICATION_ERROR(-20301, 'El nombre del proveedor es obligatorio');
        END IF;
        
        INSERT INTO PROVEEDORES (fecha, unidadPrecio, cantidad, nombreCliente, idProveedor, nombreProveedor,idconsultorio)
        VALUES (xfecha, xunidadPrecio, xcantidad, xnombreCliente, xidProveedor, xnombreProveedor,xidconsultorio);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20300 OR SQLCODE = -20301 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20302, 'Error al agregar proveedor.');
            END IF;
    END AD_PROVEEDORES;

    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    PROCEDURE MOD_PROVEEDORES(xfecha IN DATE, xunidadPrecio IN NUMBER, xcantidad IN NUMBER,xidProveedor IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del proveedor
        SELECT COUNT(*) INTO v_count 
        FROM PROVEEDORES 
        WHERE idProveedor = xidProveedor;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20303, 'El proveedor no existe');
        END IF;
        
        UPDATE PROVEEDORES SET fecha = xfecha, unidadPrecio = xunidadPrecio, cantidad = xcantidad WHERE idProveedor = xidProveedor;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20303 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20304, 'Error al modificar proveedor ');
            END IF;
    END MOD_PROVEEDORES;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
   
    FUNCTION CO_PROVEEDORES(xidProveedor IN NUMBER) RETURN SYS_REFCURSOR IS c_proveedores SYS_REFCURSOR;
    BEGIN
        OPEN c_proveedores FOR
            SELECT * 
            FROM PROVEEDORES
            WHERE  idProveedor = xidProveedor;
        RETURN c_proveedores;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20305, 'Error al consultar proveedores: ' || SQLERRM);
    END CO_PROVEEDORES;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    
    PROCEDURE EL_PROVEEDORES(xidProveedor IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del proveedor
        SELECT COUNT(*) INTO v_count 
        FROM PROVEEDORES 
        WHERE idProveedor = xidProveedor;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20306, 'El proveedor no existe');
        END IF;
        
        -- Verificar si tiene inventarios asociados
        SELECT COUNT(*) INTO v_count 
        FROM INVENTARIOS 
        WHERE idProveedor = xidProveedor;
        
        IF v_count > 0 THEN
            RAISE_APPLICATION_ERROR(-20307, 'No se puede eliminar, el proveedor tiene inventarios asociados');
        END IF;
        
        DELETE FROM PROVEEDORES WHERE idProveedor = xidProveedor;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20306 OR SQLCODE = -20307 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20308, 'Error al eliminar proveedor.');
            END IF;
    END EL_PROVEEDORES;
    --------------------------------------------------------------------------------
    -------------------------------------------------------------------------------
    
    PROCEDURE AD_INVENTARIOS(xidInventario IN NUMBER, xfechaUltimaRevision IN DATE, xtotalInventario IN NUMBER, xubicacion IN VARCHAR, xestado IN VARCHAR, xidProveedor IN NUMBER, xcedulaOdontologo IN NUMBER) IS
    BEGIN
        -- Validar campos obligatorios
        IF xidInventario IS NULL THEN
            RAISE_APPLICATION_ERROR(-20310, 'El ID del inventario es obligatorio');
        END IF;
        
        INSERT INTO INVENTARIOS (idInventario, fechaUltimaRevision,  totalInventario,  ubicacion, estado, idProveedor, cedulaOdontologo)
        VALUES (xidInventario,  xfechaUltimaRevision, xtotalInventario, xubicacion, xestado, xidProveedor,  xcedulaOdontologo);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20310 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20311, 'Error al agregar inventario.' );
            END IF;
    END AD_INVENTARIOS;

    ------------------------------------------------------------------------------
    -----------------------------------------------------------------------------
    PROCEDURE MOD_INVENTARIOS(xidProveedor IN NUMBER, xfechaUltimaRevision IN DATE, xtotalInventario IN NUMBER, xubicacion IN VARCHAR, xestado IN VARCHAR,xidInventario IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del inventario
        SELECT COUNT(*) INTO v_count 
        FROM INVENTARIOS 
        WHERE idInventario = xidInventario;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20312, 'El inventario no existe');
        END IF;
        
        UPDATE INVENTARIOS 
        SET idProveedor = xidProveedor,
            fechaUltimaRevision = xfechaUltimaRevision,
            totalInventario = xtotalInventario,
            ubicacion = xubicacion,
            estado = xestado
        WHERE idInventario = xidInventario;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20312 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20313, 'Error al modificar inventario.');
            END IF;
    END MOD_INVENTARIOS;
    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    
    FUNCTION CO_INVENTARIOS(xidInventario IN NUMBER ) RETURN SYS_REFCURSOR IS c_inventarios SYS_REFCURSOR;
    BEGIN
        OPEN c_inventarios FOR
            SELECT * 
            FROM INVENTARIOS
            WHERE idInventario = xidInventario; 
        RETURN c_inventarios;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20314, 'Error al consultar inventarios.');
    END CO_INVENTARIOS;
    -----------------------------------------------------------------------------------
    -----------------------------------------------------------------------------------
    -- Procedimiento para eliminar inventarios
    PROCEDURE EL_INVENTARIOS(xidInventario IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del inventario
        SELECT COUNT(*) INTO v_count 
        FROM INVENTARIOS 
        WHERE idInventario = xidInventario;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20315, 'El inventario no existe');
        END IF;
        
        -- Verificar si tiene productos asociados
        SELECT COUNT(*) INTO v_count 
        FROM PRODUCTOS 
        WHERE idInventario = xidInventario;
        
        IF v_count > 0 THEN
            RAISE_APPLICATION_ERROR(-20316, 'No se puede eliminar, el inventario tiene productos asociados');
        END IF;
        
        DELETE FROM INVENTARIOS WHERE idInventario = xidInventario;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20315 OR SQLCODE = -20316 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20317, 'Error al eliminar inventario.');
            END IF;
    END EL_INVENTARIOS;
    ---------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    PROCEDURE AD_PRODUCTOS(xidProducto IN NUMBER, xmodeloProducto IN NUMBER, xdescripcionProducto IN VARCHAR, xprecio IN NUMBER, xtipoProducto IN VARCHAR, xinstruccionUso IN VARCHAR, xnombreProducto IN VARCHAR, xstock IN NUMBER, xestado IN VARCHAR, xidInventario IN NUMBER) IS
    BEGIN
        -- Validar campos obligatorios
        IF xidProducto IS NULL THEN
            RAISE_APPLICATION_ERROR(-20320, 'El ID del producto es obligatorio');
        END IF;
        
        IF xnombreProducto IS NULL THEN
            RAISE_APPLICATION_ERROR(-20321, 'El nombre del producto es obligatorio');
        END IF;
        
        INSERT INTO PRODUCTOS (idProducto, modeloProducto, descripcionProducto, precio, tipoProducto, instruccionUso, nombreProducto, stock, estado, idInventario)
        VALUES (xidProducto, xmodeloProducto, xdescripcionProducto, xprecio, xtipoProducto, xinstruccionUso, xnombreProducto, xstock, xestado, xidInventario);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20320 OR SQLCODE = -20321 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20322, 'Error al agregar producto.');
            END IF;
    END AD_PRODUCTOS;

    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    PROCEDURE MOD_PRODUCTOS(xidProducto IN NUMBER,xdescripcionProducto IN VARCHAR, xprecio IN NUMBER, xinstruccionUso IN VARCHAR, xstock IN NUMBER, xestado IN VARCHAR) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del producto
        SELECT COUNT(*) INTO v_count 
        FROM PRODUCTOS 
        WHERE idProducto = xidProducto;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20323, 'El producto no existe');
        END IF;
        
        UPDATE PRODUCTOS 
        SET descripcionProducto = xdescripcionProducto,precio = xprecio,instruccionUso = xinstruccionUso,stock = xstock,estado = xestado
        WHERE idProducto = xidProducto;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20323 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20324, 'Error al modificar producto.');
            END IF;
    END MOD_PRODUCTOS;

    -----------------------------------------------------------------------------------
    -----------------------------------------------------------------------------------
    FUNCTION CO_PRODUCTOS(xidProducto IN NUMBER ) RETURN SYS_REFCURSOR IS  c_productos SYS_REFCURSOR;
    BEGIN
        OPEN c_productos FOR
            SELECT * 
            FROM PRODUCTOS
            WHERE idProducto = xidProducto;
        RETURN c_productos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20325, 'Error al consultar productos: ' || SQLERRM);
    END CO_PRODUCTOS;
    -----------------------------------------------------------------------------------
    -----------------------------------------------------------------------------------
    -- Procedimiento para eliminar productos
    PROCEDURE EL_PRODUCTOS(xidProducto IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del producto
        SELECT COUNT(*) INTO v_count 
        FROM PRODUCTOS 
        WHERE idProducto = xidProducto;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20326, 'El producto no existe');
        END IF;
        
        DELETE FROM PRODUCTOS 
        WHERE idProducto = xidProducto;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20326 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20327, 'Error al eliminar producto.');
            END IF;
    END EL_PRODUCTOS;
    -----------------------------------------------------------------------------
    -----------------------------------------------------------------------------
    PROCEDURE AD_INSUMOS(xcodigo IN NUMBER, xnombreClinico IN VARCHAR, xcaducidad IN VARCHAR, xloteFabricante IN NUMBER, xdescripcion IN VARCHAR, xclasificacion IN VARCHAR, xidInventario IN NUMBER) IS
    BEGIN
        -- Validar campos obligatorios
        IF xcodigo IS NULL THEN
            RAISE_APPLICATION_ERROR(-20330, 'El código del insumo es obligatorio');
        END IF;
        
        IF xnombreClinico IS NULL THEN
            RAISE_APPLICATION_ERROR(-20331, 'El nombre clínico es obligatorio');
        END IF;
        
        INSERT INTO INSUMOS (codigo, nombreClinico, caducidad, loteFabricante, descripcion, clasificacion,idInventario)
        VALUES (xcodigo,xnombreClinico, xcaducidad, xloteFabricante, xdescripcion, xclasificacion, xidInventario);
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20330 OR SQLCODE = -20331 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20332, 'Error al agregar insumo.');
            END IF;
    END AD_INSUMOS;
    ---------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    PROCEDURE MOD_INSUMOS(xcodigo IN NUMBER, xdescripcion IN VARCHAR, xclasificacion IN VARCHAR) IS  v_count NUMBER;
    BEGIN
        -- Verificar existencia del insumo
        SELECT COUNT(*) INTO v_count 
        FROM INSUMOS 
        WHERE codigo = xcodigo;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20333, 'El insumo no existe');
        END IF;
        
        UPDATE INSUMOS SET descripcion = xdescripcion,clasificacion = xclasificacion WHERE codigo = xcodigo;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20333 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20334, 'Error al modificar insumo.');
            END IF;
    END MOD_INSUMOS;

    -----------------------------------------------------------------------------
    -----------------------------------------------------------------------------
    FUNCTION CO_INSUMOS(xcodigo IN NUMBER) RETURN SYS_REFCURSOR IS c_insumos SYS_REFCURSOR;
    BEGIN
        OPEN c_insumos FOR
            SELECT * 
            FROM INSUMOS
            WHERE  codigo = xcodigo;
        RETURN c_insumos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20335, 'Error al consultar insumos: ' || SQLERRM);
    END CO_INSUMOS;

    ----------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    
    PROCEDURE EL_INSUMOS(xcodigo IN NUMBER) IS v_count NUMBER;
    BEGIN
        -- Verificar existencia del insumo
        SELECT COUNT(*) INTO v_count 
        FROM INSUMOS 
        WHERE codigo = xcodigo;
        
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20336, 'El insumo no existe');
        END IF;
        
        DELETE FROM INSUMOS WHERE codigo = xcodigo;
        
        COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            IF SQLCODE = -20336 THEN
                RAISE;
            ELSE
            RAISE_APPLICATION_ERROR(-20337, 'Error al eliminar insumo. ');
            END IF;
    END EL_INSUMOS;
    ---------------------------------------------------------------------------
    ----------------------------------------------------------------------------
    -- consultar materiales odontológicos
    FUNCTION CO_MATER_ODONT(xidProducto IN NUMBER, xtipoProducto IN VARCHAR, xnombreProducto IN VARCHAR, xprecio IN NUMBER, xnombreProveedor IN VARCHAR, xunidadprecio IN NUMBER,stock IN NUMBER) RETURN SYS_REFCURSOR IS c_materiales SYS_REFCURSOR;
    BEGIN
        OPEN c_materiales FOR
            SELECT 
                p.idProducto AS ID,
                p.nombreProducto AS Material,
                p.tipoProducto AS Categoría,
                p.precio AS "Precio Venta",
                pr.nombreProveedor AS Proveedor,
                pr.unidadPrecio AS "Precio Compra",
                (p.precio - pr.unidadPrecio) AS Margen,
                p.stock AS Disponible
            FROM 
                PRODUCTOS p
            JOIN 
                INVENTARIOS i ON p.idInventario = i.idInventario
            JOIN 
                PROVEEDORES pr ON i.idProveedor = pr.idProveedor
            ORDER BY 
                p.tipoProducto, p.nombreProducto;
                
        RETURN c_materiales;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20340, 'Error al consultar materiales odontológicos: ' || SQLERRM);
    END CO_MATER_ODONT;

    -- Función para consultar insumos y productos
    FUNCTION CO_INSUMOS_PRODUCTOS(xidProducto IN NUMBER,xnombreProducto IN VARCHAR , xstock IN NUMBER , xidInventario IN NUMBER , xcodigo IN NUMBER, xnombreClinico IN VARCHAR , xtotalInventario IN NUMBER) RETURN SYS_REFCURSOR IS c_resultado SYS_REFCURSOR;
    BEGIN
        OPEN c_resultado FOR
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
                
        RETURN c_resultado;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20341, 'Error al consultar insumos y productos: ');
    END CO_INSUMOS_PRODUCTOS;

    -- Función para consultar costos
    FUNCTION CO_COSTOS(ubicacion IN VARCHAR, xnombreProducto IN VARCHAR,xnombreProveedor IN VARCHAR ,xunidadPrecio IN NUMBER,cantidadad IN NUMBER, xfecha IN DATE, PRECIO IN NUMBER, stock IN NUMBER, estado IN VARCHAR ) RETURN SYS_REFCURSOR IS c_costos SYS_REFCURSOR;
    BEGIN
        OPEN c_costos FOR
               SELECT 
                    p.nombreProducto AS "Material Odontológico",
                    pr.nombreProveedor AS "Proveedor",
                    pr.unidadPrecio AS "Precio Unitario",
                    pr.cantidad AS "Cantidad Disponible",
                    p.precio AS "Precio de Venta",
                    p.stock AS "Stock Actual",
                    i.estado AS "Estado Inventario",
                    pr.fecha AS "Fecha Última Compra"
                FROM CONSULTORIOS c
                JOIN ODONTOLOGOS o ON c.idConsultorio = o.idConsultorio
                JOIN INVENTARIOS i ON o.cedulaOdontologo = i.cedulaOdontologo
                JOIN PRODUCTOS p ON i.idInventario = p.idInventario
                JOIN PROVEEDORES pr ON i.idProveedor = pr.idProveedor
                WHERE i.ubicacion = 'Consultorio 1';
        RETURN c_costos;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20342, 'Error al consultar costos: ' || SQLERRM);
    END CO_COSTOS;

END PC_PROVEEDORES;

    

