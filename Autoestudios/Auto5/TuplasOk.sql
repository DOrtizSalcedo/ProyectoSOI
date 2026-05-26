---TuplasOK--
/*la condicion que se esta validando en las siguientes 3 incersiones es 
que las claves foraneas de PRODUCTMODELPRODUCTDESCRIPTION deben coincidir estos valores en las tablas referenciadas*/

INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (127, 'Rear Brake', NULL);

INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('01A', 'zh-cht', 127, 2010);

INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (2010, '??????');
