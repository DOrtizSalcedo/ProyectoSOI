--ATRIBUTOSNOOK--

-- Esta insercion falla porque Culture tiene que estar en determinados valores--
INSERT INTO PRODUCTMODELPRODUCTDESCRIPTION (IdProductModelProductDescription, Culture,  ProductModelID, ProductDescriptionID )
VALUES ('01A', 'CR', 127, 2010);
-- Esta insercion falla porque la estructura que se pide para Namee es incorrecta tendria que haber o un espacio o un guion--
INSERT INTO PRODUCTMODEL (ProductModelID, Namee, CatalogDescription)
VALUES (82, LL Road Seat/Saddle, NULL);
-- Esta insercion falla porque -888 es negativo--
INSERT INTO PRODUCTDESCRIPTION (ProductDescriptionID, Descriptioon)
VALUES (-888, Lightweight foam-padded saddle.);
