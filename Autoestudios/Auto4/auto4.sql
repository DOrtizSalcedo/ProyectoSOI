CREATE TABLE PRODUCTMODEL (
    ProductModelID  NUMBER(10),
    Namee VARCHAR(10) NOT NULL,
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
-- XTablas --
DROP TABLE PRODUCTMODEL CASCADE CONSTRAINTS;
DROP TABLE PRODUCTMODELPRODUCTDESCRIPTION CASCADE CONSTRAINTS;
DROP TABLE PRODUCTDESCRIPTION CASCADE CONSTRAINTS;

-- Primarias --

ALTER TABLE PRODUCTMODEL
ADD CONSTRAINT PK_PPRODUCTMODEL PRIMARY KEY (ProductModelID);

ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION
ADD CONSTRAINT PK_PPRODUCTMODELPRODUCTDESCRIPTION PRIMARY KEY (IdProductModelProductDescription);

ALTER TABLE PRODUCTDESCRIPTION 
ADD CONSTRAINT PK_PRODUCTDESCRIPTION PRIMARY KEY (ProductDescriptionID);

-- Unicas --
ALTER TABLE PRODUCTMODEL
ADD CONSTRAINT UK_PMOEL_NAME UNIQUE (Namee);

-- Foraneas --

ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION
ADD CONSTRAINT FK_PMODELPRODUCT_PMODEL
FOREIGN KEY (ProductModelID) REFERENCES PRODUCTMODEL(ProductModelID);

ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION
ADD CONSTRAINT FK_PMODELPRODUCT_PDESCRIPTION
FOREIGN KEY (ProductDescriptionID) REFERENCES PRODUCTDESCRIPTION(ProductDescriptionID);

-- Atributos --
/*
CREATE DOMAIN TCULTURE AS VARCHAR(6) CONSTRAINT
CHECK (VALUE IN ('en', 'ar', 'fr', 'th', 'he', 'zh-cht', 'co')); */

ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION
ADD CONSTRAINT CK_PMODELPRODUCT_CULTURE CHECK (Culture IN ('en', 'ar', 'fr', 'th', 'he', 'zh-cht', 'co'));

/*
CREATE DOMAIN TPMName AS VARCHAR(10) CONSTRAINT
CHECK (VALUE LIKE '% %' OR VALUE LIKE '%-%'); */

ALTER TABLE PRODUCTMODEL
ADD CONSTRAINT CK_PMODEL_NAME CHECK (Namee LIKE '% %' OR Namee LIKE '%-%');

/*CREATE DOMAIN TT10Natural AS NUMBER(10) CONSTRAINT
CHECK (VALUE > 0);*/

ALTER TABLE PRODUCTDESCRIPTION
ADD CONSTRAINT CK_PDESCRIPTION_ID CHECK (ProductDescriptionID > 0);

ALTER TABLE PRODUCTMODEL
ADD CONSTRAINT CK_PMODEL_ID CHECK (ProductModelID > 0);

-- TuplasOK --
/*la condicion que se esta validando en las siguientes 3 incersiones es 
que las claves foraneas de PRODUCTMODELPRODUCTDESCRIPTION deben coincidir estos valores en las tablas referenciadas*/

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (127, 'Rear Brake', NULL);

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('01A', 'zh-cht', 127, 2010);

INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (2010, '??????');

-- TuplasNoOK --

/*la condicion que se esta validando en las siguientes 3 incersiones es 
que las claves foraneas de PRODUCTMODELPRODUCTDESCRIPTION deben coincidir
estos valores en las tablas referenciadas, sin embargo, en este caso falla ya que 126 no se encuentra en la tabla PRODUCTMODEL 
ni 1997 PRODUCTDESCRIPTION */

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (125, 'Road Wheel', NULL);

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('12J', 'he', 126, 1997);

INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (1900, '????????,??????????');

-- PRODUCTMODEL sin el atributo Namee --
INSERT INTO PRODUCTMODEL (ProductModelID, CatalogDescription)
VALUES (5, 'Descripción');

-- Duplicado de clave primaria en PRODUCTDESCRIPTION --
INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (1900, 'Aluminum alloy cups and a hollow axle.');

-- AtributosOK --

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (19, 'Mountain-1', NULL);

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('0B3', 'th', 19, 1862);

INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (1862, '??????');

-- AtributosNoOK --

-- Esta insercion falla porque Culture tiene que estar en determinados valores --
INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('01A', 'CR', 127, 2010);
-- Esta insercion falla porque name es un nombre muy largo --
INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (82, 'HL Mountain Frame', NULL);
-- Esta insercion falla porque -888 es negativo --
INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (-888, 'Lightweight foam-padded saddle.');

-- ELIMINAR FORANEAS --
ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION
DROP CONSTRAINT FK_PMODELPRODUCT_PMODEL;

ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION 
DROP CONSTRAINT FK_PMODELPRODUCT_PDESCRIPTION;

-- CREAR ACCIONES CON CASCADE --
ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION ADD CONSTRAINT FK_PMODELPRODUCT_PMODEL
FOREIGN KEY (ProductModelID) REFERENCES PRODUCTMODEL(ProductModelID)ON DELETE CASCADE;

ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION ADD CONSTRAINT FK_PMODELPRODUCT_PDESCRIPTION
FOREIGN KEY (ProductDescriptionID) REFERENCES PRODUCTDESCRIPTION(ProductDescriptionID)ON DELETE CASCADE;

-- AccionesOK --

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (19, 'Mountain-1', NULL);
INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('02B', 'en', 19, 704);
INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (704, 'A light yet stiff aluminum bar for long distance riding.');

-- El registro en PRODUCTMODELPRODUCTDESCRIPTION con ProductModelID = 19 también se elimina --
DELETE FROM PRODUCTMODEL WHERE ProductModelID = 19;

-- El valor de ProductDescriptionID en PRODUCTMODELPRODUCTDESCRIPTION se actualiza a 100. --
UPDATE PRODUCTDESCRIPTION SET ProductDescriptionID = 100 WHERE ProductDescriptionID = 704;

-- CREAR ACCIONES CON SET NULL --

ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION ADD CONSTRAINT FK_PMODELPRODUCT_PMODEL
FOREIGN KEY (ProductModelID) REFERENCES PRODUCTMODEL(ProductModelID) ON DELETE SET NULL;

ALTER TABLE PRODUCTMODELPRODUCTDESCRIPTION ADD CONSTRAINT FK_PMODELPRODUCT_PDESCRIPTION
FOREIGN KEY (ProductDescriptionID) REFERENCES PRODUCTDESCRIPTION(ProductDescriptionID) ON DELETE SET NULL;

-- AccionesOK --

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (30, 'Road-650', NULL);

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('12J', 'he', 30, 701);

INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (701	, 'Anatomically shaped aluminum tube bar will suit all riders.');

-- El valor de ProductModelID en PRODUCTMODELPRODUCTDESCRIPTION se establece en NULL.--
DELETE FROM PRODUCTMODEL WHERE ProductModelID = 30;

-- El valor de ProductDescriptionID en PRODUCTMODELPRODUCTDESCRIPTION se establece en NULL. --
UPDATE PRODUCTDESCRIPTION SET ProductDescriptionID = 345 WHERE ProductDescriptionID = 701;

-- Disparadores --
-- Ad --
BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE PRODUCTMODEL_SEQ';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -2289 THEN
         RAISE;
      END IF;
END;

CREATE SEQUENCE PRODUCTMODEL_SEQ
    INCREMENT BY 1
    START WITH 1
    MINVALUE 1
    MAXVALUE 128
    CYCLE;

CREATE OR REPLACE TRIGGER TR_PMODEL_BI
    BEFORE INSERT
    ON PRODUCTMODEL 
    FOR EACH ROW
BEGIN 
    IF :NEW.ProductModelID IS NULL THEN 
        :NEW.ProductModelID := PRODUCTMODEL_SEQ.NEXTVAL;
    END IF;
END;
--
CREATE OR REPLACE TRIGGER TR_PMODEL_AI
    BEFORE INSERT
    ON PRODUCTMODEL
    FOR EACH ROW
BEGIN
    IF :NEW.CatalogDescription IS NULL THEN
        :NEW.CatalogDescription := 'Descripcion en ingles del catalogo';
    END IF;
    IF :NEW.Namee IS NULL THEN
        :NEW.Namee := :NEW.CatalogDescription;
    END IF;
END;

-- Mo --

CREATE OR REPLACE TRIGGER TR_PMODEL_BU
    BEFORE UPDATE
    ON PRODUCTMODEL
    FOR EACH ROW
BEGIN
     RAISE_APPLICATION_ERROR(-20001, 'Los datos dados no se pueden modificar');
END;
/
CREATE OR REPLACE TRIGGER TR_PMODELPRODUCT_BU
    BEFORE UPDATE
    ON PRODUCTMODELPRODUCTDESCRIPTION
    FOR EACH ROW
BEGIN
    RAISE_APPLICATION_ERROR(-20001, 'Los datos dados no se pueden modificar');
END;
/

CREATE OR REPLACE TRIGGER TR_PDESCRIPTION_BU
    BEFORE UPDATE
    ON PRODUCTDESCRIPTION 
    FOR EACH ROW
BEGIN
    RAISE_APPLICATION_ERROR(-20001, 'Los datos dados no se pueden modificar');
END;
/

CREATE OR REPLACE TRIGGER UK_PMODELPRODUCT_ID_CULTURE
    BEFORE INSERT OR UPDATE OF Culture 
    ON PRODUCTMODELPRODUCTDESCRIPTION
    FOR EACH ROW
DECLARE
    DISTINTO NUMBER;
BEGIN
    SELECT COUNT(*) INTO DISTINTO 
    FROM PRODUCTMODELPRODUCTDESCRIPTION 
    WHERE Culture = :NEW.Culture AND ProductModelID = :NEW.ProductModelID;
    
    IF :NEW.Culture IN ('en', 'ar', 'fr', 'th', 'he', 'zh-cht', 'co') THEN
        :NEW.Culture := 'desc';

        IF (DISTINTO > 1) THEN
            RAISE_APPLICATION_ERROR(-20001, 'Los datos dados no se pueden modificar');
        END IF;
    END IF;
END;
/

-- El --

CREATE OR REPLACE TRIGGER FK_PMODELPRODUCT_PMODEL
    BEFORE DELETE
    ON PRODUCTMODEL
    FOR EACH ROW
    
DECLARE
    asocia NUMBER;
BEGIN
    SELECT COUNT(*) INTO asocia
    FROM PRODUCTMODELPRODUCTDESCRIPTION
    WHERE ProductModelID = :OLD.ProductModelID;
    
    IF asocia > 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'No se puede eliminar el modelo porque tiene ' || asocia || ' descripciones asociadas.');
    END IF;
END;
/

-- Co --
-- Eliminar la secuencia existente si es necesario --
BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE PMODELPRODUCT_SEQ';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -2289 THEN
         RAISE;
      END IF;
END;
/

CREATE SEQUENCE PMODELPRODUCT_SEQ
    INCREMENT BY 1
    START WITH 1
    MINVALUE 1
    NOCYCLE;

CREATE OR REPLACE TRIGGER TR_PMODELPRODUCT_BI
BEFORE INSERT ON PRODUCTMODEL
FOR EACH ROW
DECLARE
    v_description_exists NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_description_exists
    FROM PRODUCTMODELPRODUCTDESCRIPTION 
    WHERE ProductModelID = :NEW.ProductModelID;
    
    IF v_description_exists = 0 THEN
        :NEW.ProductModelID := PMODELPRODUCT_SEQ.NEXTVAL;
    ELSE
        RAISE_APPLICATION_ERROR(-20003, 'Ya existe una descripción para este modelo de producto.');
    END IF;
END;
/

-- XDisparadores --

DROP TRIGGER TR_PMODEL_BI
DROP TRIGGER TR_PMODEL_AI
DROP TRIGGER TR_PMODEL_BU
DROP TRIGGER TR_PMODELPRODUCT_BU
DROP TRIGGER TR_PDESCRIPTION_BU
DROP TRIGGER UK_PMODELPRODUCT_ID_CULTURE

-- DisparadoresOK --

-- TR_PMODEL_BI --

INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(NULL,'Cycling', '???');
INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(NULL,'Road-250','¡¡¡');
INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(NULL,'LL Road','???¿¿¿');

-- TR_PMODEL_AI --

INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(38,'Womens Ti',NULL);
INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(32,'Short-Sle', NULL);
INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(34,'Touring-1',NULL);

-- TR_PMODEL_BU --

INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(21,'Classic V', '?????');

INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(43,'L Touring', '?????');

UPDATE PRODUCTMODEL SET Namee = 'Road-150' WHERE productModelID = 21;
UPDATE PRODUCTMODEL SET CatalogDescription = '¡¡¡¡' WHERE productModelID = 43;
UPDATE PRODUCTMODEL SET CatalogDescription = '5ER' WHERE productModelID = 21;

-- TR_PMODELPRODUCT_BU --

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION(IdProductModelProductDescription,Culture,ProductModelID ,ProductDescriptionID)
VALUES('01A', 'zh-cht', 127, 2010);

UPDATE PRODUCTMODELPRODUCTDESCRIPTION SET Culture = 'fr' WHERE IdProductModelProductDescription = '01A';
UPDATE PRODUCTMODELPRODUCTDESCRIPTION SET ProductModelID = '21' WHERE IdProductModelProductDescription = '01A';
UPDATE PRODUCTMODELPRODUCTDESCRIPTION SET ProductDescriptionID = '1998' WHERE IdProductModelProductDescription = '01A';

-- TR_PDESCRIPTION_BU --

INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (1212, '??????');

UPDATE PRODUCTDESCRIPTION SET Descriptioon = 'HOLA' WHERE ProductDescriptionID = '1212';
UPDATE PRODUCTDESCRIPTION SET Descriptioon = '12345' WHERE ProductDescriptionID = '1212';
UPDATE PRODUCTDESCRIPTION SET Descriptioon = 'H8HF' WHERE ProductDescriptionID = '1212';

-- UK_PMODELPRODUCT_ID_CULTURE --

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (4, 'Road-150', NULL);
INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (4, 'Aluminum alloy cups; large diameter spindle.');

-- Funciona --
INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('02B', 'fr', 4, 4);

-- Esta debe fallar (cultura no válida) --
INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture, ProductModelID, ProductDescriptionID)
VALUES ('03J', 'gf', 4, 4);

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture, ProductModelID, ProductDescriptionID)
VALUES ('02B', 'he', 4, 4);

-- Esta actualización debe fallar --

UPDATE PRODUCTMODELPRODUCTDESCRIPTION SET Culture = 'en' WHERE IdProductModelProductDescription = '02B';

UPDATE PRODUCTMODELPRODUCTDESCRIPTION SET Culture = 'ar' WHERE IdProductModelProductDescription = '02B';

-- FK_PMODELPRODUCT_PMODEL --

DELETE FROM PRODUCTMODEL WHERE ProductModelID = 127;
DELETE FROM PRODUCTMODEL WHERE ProductModelID = 30;
DELETE FROM PRODUCTMODEL WHERE ProductModelID = 19;

--TR_PMODELPRODUCT_BI--

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (7, 'Sport-1', NULL);
INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('09B', 'fr', 7, 605);
INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (605, 'Super rigid spindle.');

DELETE FROM PRODUCTMODEL 
WHERE ProductModelID = 1;

-- Se inserta un duplicado --

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture, ProductModelID, ProductDescriptionID)
VALUES ('09B', 'fr', 7, 605);

-- Se intenta validar la insercion con otra cultura --
INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture, ProductModelID, ProductDescriptionID)
VALUES ('04B', 'ar', 7, 605);
