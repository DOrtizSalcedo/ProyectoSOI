-- Tablas --
CREATE TABLE PRODUCTMODEL (
    ProductModelID  NUMBER(20) NOT NULL,
    Namee VARCHAR(50) NOT NULL,
    CatalogDescription VARCHAR (255)
);

CREATE TABLE PRODUCTMODELPRODUCTDESCRIPTION (
    IdProductModelProductDescription VARCHAR(20),
    Culture VARCHAR(6),
    ProductModelID NUMBER(10) NOT NULL,
    ProductDescriptionID NUMBER(10) NOT NULL
);

CREATE TABLE PRODUCTDESCRIPTION (
    ProductDescriptionID NUMBER(10) NOT NULL,
    Descriptioon VARCHAR (555) NOT NULL
);

DROP TABLE PRODUCTMODEL CASCADE CONSTRAINTS;
DROP TABLE PRODUCTMODELPRODUCTDESCRIPTION CASCADE CONSTRAINTS;
DROP TABLE PRODUCTDESCRIPTION CASCADE CONSTRAINTS;


/*La estructura que vamos a utilizar es la de modificar una tabla para agregar una columna,
sin embargo, le modificamos en el tipo de dato por XMLTYPE*/

---ADD COLUMN

ALTER TABLE PRODUCTMODEL 
ADD AVendido XMLTYPE NULL;

ALTER TABLE PRODUCTMODEL 
ADD galeria XMLTYPE NULL;

ALTER TABLE PRODUCTMODEL 
ADD descripcion XMLTYPE NULL;


-- POBLAR
INSERT INTO PRODUCTMODEL 
VALUES(1, 'Classic Vest', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year ="2024"/>
        <Informacion comentario="Excelente producto"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="Classic Vest"/>
        <uurl direccion="www.hola.com"/>
        <ciudadTomada ciudad="Cali"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="El mejor producto"/>
        <tipodescripcion tipo="Positivos"/>
    </descripcion>');
--------------------------------------------------------------------------------
INSERT INTO PRODUCTMODEL 
VALUES(2, 'Cycling Cap', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="2022"/>
        <Informacion comentario="producto de buena calidad"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="Cycling Cap"/>
        <uurl direccion="www.montañas.com"/>
        <ciudadTomada ciudad="Barranquilla"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="Muy buen precio"/>
        <tipodescripcion tipo="Positivos"/>
    </descripcion>');
----------------------------------------------------------    
INSERT INTO PRODUCTMODEL 
VALUES(3, 'Full-Finger Gloves', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="2021"/>
        <Informacion comentario="EXCELENTE"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="Full-Finger Gloves"/>
        <uurl direccion="www.guantes.com"/>
        <ciudadTomada ciudad="Nueva York"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="Me protege todo el tiempo"/>
        <tipodescripcion tipo="Positivos"/>
    </descripcion>');
--------------------------------------------------------------------------------
INSERT INTO PRODUCTMODEL 
VALUES(4, 'Half-Finger Gloves', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="2025"/>
        <Informacion comentario="Recomendado"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="Half-Finger Gloves"/>
        <uurl direccion="www.guantes2.com"/>
        <ciudadTomada ciudad="Nueva York"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="Son muy calientitos"/>
        <tipodescripcion tipo="Positivos"/>
    </descripcion>');      
--------------------------------------------------------------------------------    
INSERT INTO PRODUCTMODEL 
VALUES(5, 'HL Mountain Frame', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="2020"/>
        <Informacion comentario="Puede mejorar la calidad"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="HL Mountain Frame"/>
        <uurl direccion="www.guantes2.com"/>
        <ciudadTomada ciudad="Nueva York"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="No me gustaron"/>
        <tipodescripcion tipo="Negativos"/>
    </descripcion>');  
--------------------------------------------------------------------------------    
INSERT INTO PRODUCTMODEL 
VALUES(6, 'HL Road Frame', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="2024"/>
        <Informacion comentario="Muy mala calidad y el precio es muy elevado"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="HL Road Frame"/>
        <uurl direccion="www.Visistame_1.com"/>
        <ciudadTomada ciudad="Rusia"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="No me gustaron"/>
        <tipodescripcion tipo="Negativos"/>
    </descripcion>');  
--------------------------------------------------------------------------------
INSERT INTO PRODUCTMODEL 
VALUES(7, 'HL Touring Frame', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="2025"/>
        <Informacion comentario="Me encantaron, son los mejores"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="HL Touring Frame"/>
        <uurl direccion="www.touring23.com"/>
        <ciudadTomada ciudad="siberia"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="el mejor producto que he adquirido"/>
        <tipodescripcion tipo="Positivos"/>
    </descripcion>');

-------------------------------------------------------------------------------   
INSERT INTO PRODUCTMODEL 
VALUES(8, 'LL Mountain Frame', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="NULL"/>
        <Informacion comentario="NULL"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="LL Mountain Frame"/>
        <uurl direccion="www.montaña35.com"/>
        <ciudadTomada ciudad="siberia"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="El producto puede mejorar"/>
        <tipodescripcion tipo="Negativos"/>
    </descripcion>');
--------------------------------------------------------------------------------    
INSERT INTO PRODUCTMODEL 
VALUES(9, 'LL Road Frame', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="2012"/>
        <Informacion comentario="NULL"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="LL Road Frame"/>
        <uurl direccion="www.roadF2.com"/>
        <ciudadTomada ciudad="Argentina"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="El producto es muy bueno, sin embargo, puede mejorar"/>
        <tipodescripcion tipo="Positivos"/>
    </descripcion>');  
--------------------------------------------------------------------------------
INSERT INTO PRODUCTMODEL 
VALUES(10, 'LL Touring Frame', NULL, 
    '<?xml version="1.0"?>
    <AVendido>
        <AVendi year="2019"/>
        <Informacion comentario="NULL"/>
    </AVendido>', 
    '<?xml version="1.1"?>
    <galeria>
        <nombreProducto name="LL Touring Frame"/>
        <uurl direccion="www.tourF2.com"/>
        <ciudadTomada ciudad="Argentina"/>
    </galeria>',
    '<?xml version="1.0"?>
    <descripcion>
        <descripciones texto="Puede mejorar"/>
        <tipodescripcion tipo="Positivos"/>
    </descripcion>');
---------------------------------------------------------------------------------
-- CONSULTAS --
-- GALERIA --
/*La galeria de un modelo expecifico dado el identificador.*/

SELECT ProductModelID,Namee,
    EXTRACTVALUE(galeria, '/galeria/nombreProducto/@name') AS NombreProducto,
    EXTRACTVALUE(galeria, '/galeria/uurl/@direccion') AS URL,
    EXTRACTVALUE(galeria, '/galeria/ciudadTomada/@ciudad') AS Ciudad
FROM PRODUCTMODEL
WHERE ProductModelID = :id_modelo;
    
/*Los nombre y año de los modelos que han logrado premio por productos mas
vendidos.*/

SELECT PRODUCTMODEL.Namee AS NombreProducto, EXTRACTVALUE(AVendido, '/AVendido/AVendi/@year') AS YearPremio
FROM PRODUCTMODEL
WHERE EXTRACTVALUE(AVendido, '/AVendido/AVendi/@year') != 'NULL';


/* El porcentaje de modelos que solo tienen comentarios negativos.*/

SELECT (COUNT(CASE WHEN EXTRACTVALUE(descripcion, '/descripcion/tipodescripcion/@tipo') = 'Negativo' THEN 1 END) / 
     COUNT(*)) * 100 AS PorcentajeNegativos
FROM PRODUCTMODEL;

/*Propongan e implementen otras dos consultas.*/

--Mostar la galeria de las decipcciones negativas--

SELECT PRODUCTMODEL.ProductModelID AS IdProducto,PRODUCTMODEL.Namee AS NombreProducto,
    -- Datos de la descripcion 
    descripcion.TipoComentario,
    descripcion.TextoComentario,
    -- Datos de la galeria
    galeria.NombreEnGaleria,
    galeria.UurlProducto,
    galeria.CiudadTomada
FROM PRODUCTMODEL,
    -- Se extraen datos de la descripcion (XML)
    XMLTABLE('/descripcion' PASSING PRODUCTMODEL.descripcion COLUMNS TextoComentario VARCHAR2(500) PATH 'descripciones/@texto',
            TipoComentario VARCHAR2(50) PATH 'tipodescripcion/@tipo') descripcion,
    -- Extraer datos de la galeria (XML)
    XMLTABLE('/galeria' PASSING PRODUCTMODEL.galeria COLUMNS NombreEnGaleria VARCHAR2(100) PATH 'nombreProducto/@name', UurlProducto VARCHAR2(200) PATH 'uurl/@direccion',
    CiudadTomada VARCHAR2(100) PATH 'ciudadTomada/@ciudad') galeria
WHERE descripcion.TipoComentario = 'Negativo';

---

/*mostrar el año que mas se vendio un producto si es el tipo de descripcion es positivo*/

SELECT PRODUCTMODEL.ProductModelID AS ID_Producto,PRODUCTMODEL.Namee AS NombreProducto,  
    -- Datos de la descripcion
    descripcion.TipoComentario,
    -- Datos de añoo
     AVendido.YearVenta
FROM 
    PRODUCTMODEL,
    XMLTABLE('/descripcion' PASSING PRODUCTMODEL.descripcion 
        COLUMNS TipoComentario VARCHAR2(50) PATH 'tipodescripcion/@tipo') descripcion,
    XMLTABLE('/AVendido' PASSING PRODUCTMODEL.AVendido 
        COLUMNS YearVenta VARCHAR2(5) PATH 'AVendi/@year') AVendido
WHERE  descripcion.TipoComentario = 'Positivos' AND AVendido.YearVenta IS NOT NULL;


--------------------------------------------------------------------------------
--DEFINIENDO

/*<?xml version="1.0"?>

<!DOCTYPE PRODUCTMODEL [

        <!DOCTYPE PRODUCTMODEL [
        <!ELEMENT PRODUCTMODEL (ProductModelID, Namee, AVendido?, galeria, descripcion)>
        <!ELEMENT ProductModelID ID (#PCDATA)>
        <!ELEMENT Namee (#PCDATA)>
        <!ELEMENT AVendido (AVendi,Informacion+)>
        <!ELEMENT AVendi EMPTY>
        <!ELEMENT Informacion EMPTY>
        <!ELEMENT galeria (nombreProducto, uurl, ciudadTomada?)>
        <!ELEMENT nombreProducto EMPTY>
        <!ELEMENT uurl EMPTY>
        <!ELEMENT ciudadTomada EMPTY>
        <!ELEMENT descripcion (descripciones, descripciones?,tipodescripcion)>
        <!ELEMENT descripciones EMPTY>
        <!ELEMENT tipodescripcion EMPTY>
        
        <!ATTLIST AVendi year CDATA #REQUIRED>
        <!ATTLIST Informacion comentario CDATA #REQUIRED>
        <!ATTLIST nombreProducto name CDATA #REQUIRED>
        <!ATTLIST uurl direccion CDATA #REQUIRED>
        <!ATTLIST ciudadTomada ciudad (Nueva York|Siberia|Argentina|cali|Barranqullia|Rusia) #IMPLIED>
        <!ATTLIST descripciones texto CDATA #REQUIRED> 
        <!ATTLIST tipodescripcion tipo (positivo|negativo) #REQUIRED>
]>*/

---Propuestas
---1) las ciudades/pais deben estar entre Nueva York, Siberia, Argentina, cali, Barranqullia, Rusia 
---2) la informacion esrequerida del producto que gano al mas vendido
--------------------------------------------------------------------------------




