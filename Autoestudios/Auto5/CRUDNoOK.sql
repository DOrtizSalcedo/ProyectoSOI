-- CRUDNoOK --
BEGIN /* No se puede realizar ya que la funcion no retorna nada */
DECLARE 
        modelo SYS_REFCURSOR;
BEGIN
    modelo := PC_PMODELS.coPModels('bicicleta');
    END;
END;

BEGIN /* Inserciones incorrectas */
    PC_PMODELS.addDescription(49, '49', 'Gafas para el sol'); 
END;

BEGIN  /* Dado que es una funcion, este no retorna un procedimiento */
    :t := PC_PMODELS.consult(44); 
END;
