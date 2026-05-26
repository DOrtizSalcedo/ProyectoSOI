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
