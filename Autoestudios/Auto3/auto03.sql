ALTER TABLE ProductDescription
ADD PRIMARY KEY (ProductDescriptionID);

ALTER TABLE ProductModelProductDescription
ADD PRIMARY KEY (ProductModelID);

ALTER TABLE ProductModelProductDescription
ADD PRIMARY KEY (Culture);

ALTER TABLE ProductModel
ADD PRIMARY KEY (ProductModelID);

ALTER TABLE Product
ADD PRIMARY KEY (ProductID);

ALTER TABLE ProductCategory
ADD PRIMARY KEY (ProductCategoryID);

ALTER TABLE ProductModelProductDescription
ADD FOREIGN KEY (ProductModelID) REFERENCES ProductModel(ProductModelID);

ALTER TABLE Product
ADD FOREIGN KEY (ProductModelID) REFERENCES ProductModel(ProductModelID);

ALTER TABLE Product
ADD FOREIGN KEY (ProductCategoryID) REFERENCES ProductCategory(ProductCategoryID);

ALTER TABLE ProductModel
ADD UNIQUE (Namee);

ALTER TABLE Product
ADD UNIQUE (Namee);

ALTER TABLE ProductCategory
ADD UNIQUE (Namee);

ALTER TABLE ProductDescription
MODIFY ProductDescriptionID NUMBER(10) NOT NULL;

ALTER TABLE ProductDescription
MODIFY Descriptionn VARCHAR(555) NOT NULL;

ALTER TABLE ProductModelProductDescription
MODIFY ProductModelID NUMBER(10) NOT NULL;

ALTER TABLE ProductModelProductDescription
MODIFY ProductDescriptionID NUMBER(10) NOT NULL;

ALTER TABLE ProductModelProductDescription
MODIFY Culture VARCHAR(6) NOT NULL;

ALTER TABLE Product
MODIFY ProductID NUMBER(10) NOT NULL;

ALTER TABLE Product
MODIFY Namee VARCHAR(50) NOT NULL;

ALTER TABLE Product
MODIFY ListPrice VARCHAR(25) NOT NULL;

ALTER TABLE ProductModel
MODIFY ProductModelID NUMBER(10) NOT NULL;

ALTER TABLE ProductModel
MODIFY Namee VARCHAR(50) NOT NULL;

ALTER TABLE ProductCategory
MODIFY ProductCategoryID NUMBER(10) NOT NULL;

ALTER TABLE ProductCategory
MODIFY ParentProductCategoryID NUMBER(10) NOT NULL;

ALTER TABLE ProductCategory
MODIFY Namee VARCHAR(50) NOT NULL;

INSERT INTO ProductDescription (ProductDescriptionID, Descriptionn)
VALUES
(3, 'Chromoly steel.');