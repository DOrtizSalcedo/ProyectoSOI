-- DisparadoresOK --

--TR_PMODEL_BI--

INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(NULL,'Cycling', '???');
INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(NULL,'Road-250','¡¡¡');
INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(NULL,'LL Road','???¿¿¿');

SELECT * FROM PRODUCTMODEL;

SELECT PRODUCTMODEL_SEQ.CURRVAL FROM DUAL;
--TR_PMODEL_AI--
 

INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(38,'Womens Ti',NULL);
INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(32,'Short-Sle', NULL);
INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(34,'Touring-1',NULL);

SELECT * FROM PRODUCTMODEL;

--TR_PMODEL_BU--

INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(21,'Classic V', '?????');

INSERT INTO PRODUCTMODEL(productModelID,Namee,CatalogDescription)
VALUES(43,'L Touring', '?????');

UPDATE PRODUCTMODEL SET Namee = 'Road-150' WHERE productModelID = 21;
UPDATE PRODUCTMODEL SET CatalogDescription = '¡¡¡¡' WHERE productModelID = 43;
UPDATE PRODUCTMODEL SET CatalogDescription = '5ER' WHERE productModelID = 21;

SELECT * FROM PRODUCTMODEL;

--TR_PMODELPRODUCT_BU--

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION(IdProductModelProductDescription,Culture,ProductModelID ,ProductDescriptionID)
VALUES('01A', 'zh-cht', 127, 2010);

UPDATE PRODUCTMODELPRODUCTDESCRIPTION SET Culture = 'fr' WHERE IdProductModelProductDescription = '01A';
UPDATE PRODUCTMODELPRODUCTDESCRIPTION SET ProductModelID = '21' WHERE IdProductModelProductDescription = '01A';
UPDATE PRODUCTMODELPRODUCTDESCRIPTION SET ProductDescriptionID = '1998' WHERE IdProductModelProductDescription = '01A';

--TR_PDESCRIPTION_BU--

INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (1212, '??????');

UPDATE PRODUCTDESCRIPTION SET Descriptioon = 'HOLA' WHERE ProductDescriptionID = '1212';
UPDATE PRODUCTDESCRIPTION SET Descriptioon = '12345' WHERE ProductDescriptionID = '1212';
UPDATE PRODUCTDESCRIPTION SET Descriptioon = 'H8HF' WHERE ProductDescriptionID = '1212';
