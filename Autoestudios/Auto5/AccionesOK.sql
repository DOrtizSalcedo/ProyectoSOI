--- AccionesOK ---

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (127, 'Rear Brake' ,NULL );
INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('01A', 'zh-cht', 127, 2010);
INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (2010, '??????');

--El registro en PRODUCTMODELPRODUCTDESCRIPTION con ProductModelID = 127 también se elimina--
DELETE FROM PRODUCTMODEL WHERE ProductModelID = 127;

--- El valor de ProductDescriptionID en PRODUCTMODELPRODUCTDESCRIPTION se actualiza a 100.
UPDATE PRODUCTDESCRIPTION SET ProductDescriptionID = 100 WHERE ProductDescriptionID = 2010;


--------------------------------------------------------------------------------------------

--- AccionesOK ---

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (125, 'Mountain B', NULL);

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('12J', 'he', 125, 1997);

INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (1997, '???? ????? ???? ??????? ?????? ?????.');

---El valor de ProductModelID en PRODUCTMODELPRODUCTDESCRIPTION se establece en NULL.--
DELETE FROM PRODUCTMODEL WHERE ProductModelID = 125;

---El valor de ProductDescriptionID en PRODUCTMODELPRODUCTDESCRIPTION se establece en NULL.
UPDATE PRODUCTDESCRIPTION SET ProductDescriptionID = 345 WHERE ProductDescriptionID = 1997;
