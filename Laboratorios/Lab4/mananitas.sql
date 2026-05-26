-- Tablas --
CREATE TABLE PRODUCTO(
    nombre VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

CREATE TABLE DESAYUNO(
    nombre VARCHAR(50) NOT NULL,
    decoracion VARCHAR(20),
    persona NUMBER(5),
    recargo NUMBER(3) NOT NULL
);

CREATE TABLE ESTILO(
    nombreEstilo VARCHAR(10) NOT NULL,
    numeroFactura NUMBER(30) NOT NULL,
    descripccion VARCHAR(100) NOT NULL
);

CREATE TABLE FACTURA(
    numero NUMBER(30) NOT NULL,
    compradorCedula NUMBER(10) NOT NULL,
    destinatarioCedula NUMBER(10) NOT NULL,
    estiloNombre VARCHAR(10) NOT NULL,
    nombreDesayuno VARCHAR(50) NOT NULL,
    fecha DATE NOT NULL,
    entrega VARCHAR(30) NOT NULL,
    unidades NUMBER(10) NOT NULL,
    hora TIMESTAMP,
    detalle VARCHAR(250),
    total DECIMAL(10, 2) NOT NULL,
    estado VARCHAR(1) NOT NULL,
    boleta NUMBER(6) NOT NULL
);

CREATE TABLE CAMPANA(
    idCampana NUMBER(10) NOT NULL,
    nombreCampana VARCHAR(20) NOT NULL,
    descripccion VARCHAR(250) NOT NULL,
    presupuesto DECIMAL(10, 2) NOT NULL,
    fechaInicio  DATE,
    duracion NUMBER(2) 
);

CREATE TABLE ANUNCIO(
    codigo VARCHAR(10) NOT NULL,
    tituloCampana VARCHAR(25) NOT NULL,
    fechaInicio DATE NOT NULL,
    finAnuncio DATE NOT NULL,
    costo DECIMAL(10, 2) NOT NULL,
    estado VARCHAR(10) NOT NULL,
    idCampañasAnuncios NUMBER(10)
);

CREATE TABLE BASICO(
    nombre VARCHAR(50) NOT NULL,
    descripccion VARCHAR(10)
);

CREATE TABLE INFORMACION(
    idInformacion NUMBER(10),
    nombreDesayuno VARCHAR(25),
    productoBasico VARCHAR(25)
);

CREATE TABLE CLIENTE(
    cedula NUMBER(10) NOT NULL,
    nombre VARCHAR(10) NOT NULL,
    descuento NUMBER(2),
    direccion VARCHAR(12),
    correo VARCHAR(25)
);

CREATE TABLE FISICO(
    direccion VARCHAR(10) NOT NULL,
    dimensionAnuncio VARCHAR(10) NOT NULL,
    idAnuncioFisico VARCHAR(10) NOT NULL
);

CREATE TABLE DIGITAL(
    uurl VARCHAR(250) NOT NULL,
    especificacion VARCHAR(300) NOT NULL,
    idDigital VARCHAR(10) NOT NULL
);

CREATE TABLE SEVENDEEN(
    idSeVendeEn NUMBER(5) NOT NULL,
    nombreEstilo VARCHAR(50) NOT NULL,
    nombreDesayuno VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

CREATE TABLE SEPIDEN(
    idSePiden NUMBER(5) NOT NULL,
    numeroFactura NUMBER(30) NOT NULL,
    nombreBas VARCHAR(50) NOT NULL,
    unidades NUMBER(3) NOT NULL
);

CREATE TABLE TELEFONO(
    cedula NUMBER(10) NOT NULL,
    telefonos NUMBER(10) NOT NULL
);

-- XTablas --
DROP TABLE PRODUCTO CASCADE CONSTRAINTS;
DROP TABLE DESAYUNO CASCADE CONSTRAINTS;
DROP TABLE ESTILO CASCADE CONSTRAINTS;
DROP TABLE FACTURA CASCADE CONSTRAINTS;
DROP TABLE CAMPANA CASCADE CONSTRAINTS;
DROP TABLE ANUNCIO CASCADE CONSTRAINTS;
DROP TABLE BASICO CASCADE CONSTRAINTS;
DROP TABLE CLIENTE CASCADE CONSTRAINTS;
DROP TABLE FISICO CASCADE CONSTRAINTS;
DROP TABLE DIGITAL CASCADE CONSTRAINTS;
DROP TABLE SEVENDEEN CASCADE CONSTRAINTS;
DROP TABLE SEPIDEN CASCADE CONSTRAINTS;
DROP TABLE TELEFONO CASCADE CONSTRAINTS;
DROP TABLE INFORMACION CASCADE CONSTRAINTS;

-- PoblarOK --
-- CRUD PRODUCTO --
INSERT INTO PRODUCTO (nombre, precio)
VALUES ('Yogur', 5000);
INSERT INTO PRODUCTO (nombre, precio)
VALUES ('Pan', 7000);
INSERT INTO PRODUCTO (nombre, precio)
VALUES ('Jugos', 8000);

INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo)
VALUES ('Ingles','Bombas negras',57130, 3);
INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo)
VALUES ('Frances','Cartas', 52387, 2);
INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo)
VALUES ('Champagne', 'Cintas', 23567 , 1);

INSERT INTO BASICO (nombre, descripccion)
VALUES ('Ingles','jugo');
INSERT INTO BASICO (nombre, descripccion)
VALUES ('Frances','un cafe');
INSERT INTO BASICO (nombre, descripccion)
VALUES ('Champagne','Milo');

INSERT INTO SEVENDEEN (idSeVendeEn, nombreEstilo, nombreDesayuno, precio)
VALUES (1256,'Normal','Ingles', 20000)
INSERT INTO SEVENDEEN (idSeVendeEn, nombreEstilo, nombreDesayuno, precio)
VALUES (0863,'Normal','Frances', 40000)
INSERT INTO SEVENDEEN (idSeVendeEn, nombreEstilo, nombreDesayuno, precio)
VALUES (2343,'Lujo','Champagne', 50000)

-- CRUD ESTILO --
INSERT INTO ESTILO (nombreEstilo, numeroFactura, descripccion)
VALUES ('Simple', 1234, 'en bandejas, platos y pocillos de carton y servilletas de papel.')
INSERT INTO ESTILO (nombreEstilo,numeroFactura, descripccion)
VALUES ('Normal', 09876, 'bandejas de madera, platos, vasos y pocillos de ceramica, y servilletas de algodon.')
INSERT INTO ESTILO (nombreEstilo, numeroFactura, descripccion)
VALUES ('Lujo', 56382, 'en bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.')

-- CRUD FACTURA --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (56382, 1234567891, 987654321, 'Simple','Ingles', TO_DATE('2025-03-10', 'YYYY-MM-DD'),'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 294302);
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (9876, 4791555677, 8819325323, 'Lujo', 'Frances', TO_DATE('2025-05-19', 'YYYY-MM-DD'),'DOMICILIO', 1 , TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: amor mio, espero que este regalo te guste', 30000, 'P', 578912);
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (1234, 479584289, 3578899564, 'Normal', 'Champagne', TO_DATE('2025-05-2', 'YYYY-MM-DD'),'DOMICILIO', 1, TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: Madre hermosa, espero que este regalo te guste', 20000, 'P', 78572);

INSERT INTO SEPIDEN (idSePiden, numeroFactura, nombreBas, unidades)
VALUES (123, 56382, 'Ingles', 3);
INSERT INTO SEPIDEN (idSePiden, numeroFactura, nombreBas, unidades)
VALUES (345, 9876, 'Frances', 2);
INSERT INTO SEPIDEN (idSePiden, numeroFactura, nombreBas, unidades)
VALUES (765, 1234, 'Champagne', 4);

-- CRUD CAMPANA --
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)
VALUES (10001, 'Madrugando', 'Promocion de desayunos antes de las 6 am', 30000.00, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 3);
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)
VALUES (10002, 'Mananitas', 'Promocion de desayuno sencillo', 20000.00, TO_DATE('2023-11-01', 'YYYY-MM-DD'), 6);
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)
VALUES (10003, 'Deli Delicias', 'Promocion de desayuno normal', 15000.00, TO_DATE('2024-03-01', 'YYYY-MM-DD'), 4);

-- CRUD ANUNCIO --
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('1001', 'Madrugando' , TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F', 10001);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('1002', 'Mananitas' , TO_DATE('2023-11-01', 'YYYY-MM-DD'), TO_DATE('2025-12-04', 'YYYY-MM-DD'), 1000000, 'F', 10002);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('1003', 'Deli Delicias', TO_DATE('2024-03-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F', 10003);

INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico)
VALUES ('C #12-5','4mX6m', '1001');
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico)
VALUES ('C #20-3','20mX10m', '1002');
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico)
VALUES ('C #39-1','40cmX35cm', '1003');

INSERT INTO DIGITAL (uurl, especificacion, idDigital)
VALUES ('www.manana_madrugando1.com', 'Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos', '1001');
INSERT INTO DIGITAL (uurl, especificacion, idDigital)
VALUES ('www.manana_madrugando2.com', 'Colores e imagenes llamativas', '1002');
INSERT INTO DIGITAL (uurl, especificacion, idDigital)
VALUES ('www.manana_madrugando3.com', 'imagen interactivo', '1003');

-- CRUD CLIENTE --
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (987654321, 'Normal', 30,'Calle #12-5', 'mavelu04@gmail.com');
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (3578899564, 'Sencillo', 10, 'Calle #43-2', 'hols04@gmail.com');
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (8819325323, 'Lujo', 15, 'Calle #68-2', 'basess04@gmail.com');

INSERT INTO TELEFONO(cedula, telefonos)
VALUES(1053323792, 3227644391);
INSERT INTO TELEFONO(cedula, telefonos)
VALUES(1051357900, 3133617294);
INSERT INTO TELEFONO(cedula, telefonos)
VALUES(1054578092, 3262345678);

-- CICLO 1:PoblarNoOK --
-- CRUD PRODUCTO --
INSERT INTO PRODUCTO (nombre, precio) /*El nombre no puede exceder los 5 caracteres*/
VALUES ('Nata Nueces', 5000);
INSERT INTO PRODUCTO (nombre, precio) /*Se introduce un valor nulo en una columna que es no nula*/
VALUES ('Yogur', NULL);
INSERT INTO PRODUCTO (nombre, precio) /*El precio no debe tener valores negativos*/
VALUES ('Cafe', -9000)

-- CRUD DESAYUNO --
INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo) /*Persona no puede tener enteros negativos*/
VALUES ('Ingles', 'Bombas negras', -571303, 1);
INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo) /*Se insertan dos desayunos iguales*/
VALUES ('Frances', 'Bombas blancas', 571303, 2);
INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo)
VALUES ('Frances', 'Bombas blancas', 571303, 2);
INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo)) /*Se excede la cantidad de enteros en persona*/
VALUES ('Frances', 'Bombas azules', 57130987603, 5);

-- CRUD ESTILO --
INSERT INTO ESTILO (nombre, numeroFactura, descripccion) /*El numero de la factura solo deben ser enteros y no caracteres*/
VALUES ('Simple', 'numero100', 'en bandejas, platos y pocillos de carton y servilletas de papel.');
INSERT INTO ESTILO (nombre, numeroFactura, descripccion) /*El nombre del estilo solo debe ser Simple, Normal o Lujo*/
VALUES ('Nuevo', 408765432, 'en bandejas, platos y pocillos de carton y servilletas de papel.');
INSERT INTO ESTILO (nombre, numeroFactura, descripccion) /*La descripcion no puede ser nula*/
VALUES ('Lujo', 15234843, NULL);

-- CRUD FACTURA --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)/*Se coloca un caracter en vez de un entero en unidades*/
VALUES (56382, 1234567891, 9876543219, 'Simple','Frances' ,TO_DATE('2025-03-10', 'YYYY-MM-DD'),'DOMICILIO', dos, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 294302);
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)/*Se colocan enteros en nombreDesayuno*/
VALUES (9876, 4791555677, 881932532, 'Lujo', 'Ingles', 11111, TO_DATE('2025-05-19', 'YYYY-MM-DD'),'DOMICILIO', 1, TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: amor mio, espero que este regalo te guste', 30000, 'P', 578912);
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)/*Se exceden la cantidad de caracteres en estado*/
VALUES (1234, 479584289, 3578899, 'Normal', 'Champagne', TO_DATE('2025-05-2', 'YYYY-MM-DD'),'DOMICILIO', 1, TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: Madre hermosa, espero que este regalo te guste', 20000, 'Pendiente', 78572);

-- CRUD CAMPANA --
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)/* se mezcla cadena con numeros*/
VALUES (1001, 'Madrugando'1, 'Promocion de desayunos antes de las 6 am', 30000.00, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 3);
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)/*Se insertan enteros en vez de caracteres en nombreCampana*/
VALUES (1002, 12345, 'Promocion de desayuno sencillo', 20000.00, TO_DATE('2023-11-01', 'YYYY-MM-DD'), 6);
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)/*Cantidad de enteros exceddida en duracion*/
VALUES (1003, 'Deli Delicias', 'Promocion de desayuno normal', 15000.00, TO_DATE('2024-03-01', 'YYYY-MM-DD'), 40);

-- CRUD ANUNCIO --
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)/*Se insertan caracteres en vez de enteros en codigo*/
VALUES ('mildos', 'Madrugando' , TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F',1);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)/*Hay un valor nulo en una columna no nula*/
VALUES (1002, 'Mananitas' , TO_DATE('2025-05-18', 'YYYY-MM-DD'), TO_DATE('2025-12-04', 'YYYY-MM-DD'), 1000000, NULL ,2);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)/*Se insertan dos anuncios iguales*/
VALUES (1003, 'Deli Delicias', TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F',3);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES (1003, 'Deli Delicias', TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F',3);

-- CRUD BASICO --
INSERT INTO BASICO (nombre, descripccion) /*Se insertan enteros en vez de caracteres en nombre*/
VALUES (123,'un cafe');
INSERT INTO BASICO (nombre, descripccion) /*No existe la columna nombre*/
VALUES ('un chocolate');
INSERT INTO BASICO (nombre, descripccion) /*Se exceden la cantidad de caracteres en descripccion*/
VALUES ('ingles','un cafe con tamal junto a un pan hojaldre');

-- CRUD CLIENTE --
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) /*Se excede la cantidad de descuento*/
VALUES (1053312678, 'Sencillo', 10676, 'Calle #43-2', 3222423349, 'hols04@gmail.com');
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) /*El telefono contiene numeros negativos*/
VALUES (1053312678, 'Sencillo', 10, 'Calle #43-2', -3222423349, 'hols04@gmail.com');
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) /*Se colocan caracteres en vez de enteros*/
VALUES ('diezmillonesnovecientostreinta', 'Normal', 30, 'Calle #12-5', 3222268079, 'mavelu04@gmail.com');

-- CRUD FISICO --
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico) /*Se insertan valores nulos en una columna no nula*/
VALUES ('C #20-3', '20mX10m', NULL);
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico) /*dimensionAnuncio no tiene el caracter 'X'*/
VALUES ('C #20-3', '20m10m', 'lr104639');
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico) /*Se insertan enteros en vez de caracteres*/
VALUES ('C #39-1', '40cmX35cm', l081205);

-- CRUD DIGITAL --
INSERT INTO DIGITAL (uurl, especificacion,formato,rutaArchivos, idDigital) /*Se insertan enteros negativos en idAnuncioDigital*/
VALUES ('www.manana_madrugando1.com', 'Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos', 'Imagen', 'i.py', 3589);
INSERT INTO DIGITAL (uurl, especificacion, idDigital)/*la uurl no empieza con 'www.'*/
VALUES ('https/:manana_madrugando1.com', 'Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos', 081635);
INSERT INTO DIGITAL (uurl, especificacion, idDigital)/*Se insertan enteros negativos en idAnuncioDigital*/
VALUES ('www.manana_madrugando3.com', 'imagen interactivo', -09875);

-- CRUD SEVENDEEN --
INSERT INTO SEVENDEEN (idVentas, nombreEstilo,nombreDesayuno, precio) /*El precio contiene enteros negativos*/
VALUES (1256,'Normal','Ingles', -20000)
INSERT INTO SEVENDEEN (idVentas,nombreEstilo,nombreDesayuno, precio) /*Se coloca NULL en una columna no nula*/
VALUES (1256,'Normal', NULL, 20000)
INSERT INTO SEVENDEEN (idVentas,nombreEstilo,nombreDesayuno, precio) /*nombreDesayuno ingresado de forma incorrecta*/
VALUES (2343,'Lujo','champagne',50000)

-- CRUD SEPIDEN --
INSERT INTO SEPIDEN (idPedidos, numeroFactura, nombrebas, unidades) /*El numero de la factura debe ser mayor a 0*/
VALUES (345, -9876, 'frances', 2);
INSERT INTO SEPIDEN (idPedidos, numeroFactura, nombrebas, unidades) /*Se insertan dos sepiden iguales*/
VALUES (345, 9876, 'ingles', 2);
INSERT INTO SEPIDEN (idPedidos, numeroFactura, nombrebas, unidades) 
VALUES (345, 9876, 'ingles', 2);
INSERT INTO SEPIDEN (idPedidos, numeroFactura, nombrebas, unidades) /*Se insertan caracteres en vez de enteros en numeroFactura*/
VALUES (345, nuevemilochosientos, 'frances', 2);

-- CRUD TELEFONO --
INSERT INTO TELEFONO(cedula, telefonos) /*Se exceden la cantidad de enteros*/
VALUES(1051357900325, 3133617294);
INSERT INTO TELEFONO(cedula, telefonos) /*Las columnas contienen enteros negativos*/
VALUES(-1051357900, -3133617294);

-- CICLO 1: PoblarNoOK --
INSERT INTO PRODUCTO (nombre, precio) /*El precio recibe valores negativos y no debe ser menor a cero*/
VALUES ('Fresa', -9000);
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) /*Recibe correos sin @*/
VALUES (1053328359, 'Normal', 30,'Calle #1-5', 3222268079, 'mavelu04gmail.com' );
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)/*Recibe la cadena - en una columna que solo tiene enteros*/
VALUES (56382, 1234567891, 9876543219, 'Lujo', TO_DATE('2025-03-10', 'YYYY-MM-DD'),'DOMICILIO', dos, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 294302);

--CICLO 1: XPoblar --
DELETE FROM PRODUCTO;
DELETE FROM DESAYUNO;
DELETE FROM BASICO;
DELETE FROM ESTILO;
DELETE FROM FACTURA;
DELETE FROM CAMPANA;
DELETE FROM ANUNCIO;
DELETE FROM CLIENTE;
DELETE FROM TELEFONO;
DELETE FROM FISICO;
DELETE FROM DIGITAL;
DELETE FROM SEPIDEN;
DELETE FROM SEVENDEEN;

--CICLO 1: Atributos--
-- CRUD PRODUCTO --
ALTER TABLE PRODUCTO
ADD CONSTRAINT CK_PRODUCTO_precio CHECK (precio >= 0);

-- CRUD DESAYUNO--
ALTER TABLE DESAYUNO
ADD CONSTRAINT CK_DESAYUNO_Persona CHECK (Persona > 0);

-- CRUD ESTILO --
ALTER TABLE ESTILO
ADD CONSTRAINT CK_ESTILO_nombreEstilo CHECK (nombreEstilo IN ('Simple', 'Normal', 'Lujo'));
ALTER TABLE ESTILO
ADD CONSTRAINT CK_ESTILO_numeroFactura CHECK (numeroFactura > 0 );

--CRUD FACTURA--
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_numero CHECK (numero >= 0);
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_compradorCedula CHECK (compradorCedula >= 0);
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_destinatarioCedul CHECK (destinatarioCedula >= 0);
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_entrega CHECK (entrega = UPPER(entrega) AND entrega IN ('DOMICILIO','RECOGER', 'CONTRA ENTREGA'));
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_unidades CHECK (unidades > 0);
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_estado CHECK (estado IN ('P','N','F','E'));
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_total CHECK (MOD(total,100)=0);

--CRUD CAMPANA--
ALTER TABLE CAMPANA
ADD CONSTRAINT CK_CAMPANA_presupuesto CHECK (MOD(presupuesto,100)=0);

--CRUD ANUNCIO--
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_ANUNCIO_codigo CHECK (codigo >= 0);
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_ANUNCIO_costo CHECK (MOD(costo,100)= 0);
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_ANUNCIO_estado CHECK (estado IN ('P','C','F','E'));

--CRUD CLIENTE--
ALTER TABLE CLIENTE
ADD CONSTRAINT CK_CLIENTE_cedula CHECK (cedula >= 0);
ALTER TABLE CLIENTE
ADD CONSTRAINT CK_CLIENTE_descuento CHECK (descuento >= 0 AND descuento <= 100);
ALTER TABLE CLIENTE
ADD CONSTRAINT CK_CLIENTE_correo CHECK (correo LIKE '%@%');

-- CRUD FISICO--
ALTER TABLE FISICO
ADD CONSTRAINT CK_FISICO_dimensionAnuncio CHECK (dimensionAnuncio LIKE '%X%');

-- CRUD DIGITAL--
ALTER TABLE DIGITAL
ADD CONSTRAINT CK_DIGITAL_UURL CHECK (UURL LIKE 'www.%');

-- CRUD SEVENDEEN --
ALTER TABLE SEVENDEEN
ADD CONSTRAINT CK_SEVENDEEN_precio CHECK (precio >= 0);

--CRUD SEPIDEN --
ALTER TABLE SEPIDEN
ADD CONSTRAINT CK_SEPIDEN_numeroFactura CHECK (numeroFactura > 0);
ALTER TABLE SEPIDEN
ADD CONSTRAINT CK_SEPIDEN_unidades CHECK (unidades > 0);

--CRUD TELEFONO--
ALTER TABLE TELEFONO
ADD CONSTRAINT CK_TELEFONO_cedula CHECK (cedula > 0);
ALTER TABLE TELEFONO
ADD CONSTRAINT CK_TELEFONO_telefonos  CHECK (telefonos  > 0);

--CICLO 1: Primarias--
-- CRUD PRODUCTO --
ALTER TABLE PRODUCTO
ADD CONSTRAINT PK_PRODUCTO_idProducto PRIMARY KEY (nombre);

-- CRUD DESAYUNO --
ALTER TABLE DESAYUNO
ADD CONSTRAINT PK_DESAYUNO_nombre PRIMARY KEY (nombre);

-- CRUD ESTILO --
ALTER TABLE ESTILO
ADD CONSTRAINT PK_ESTILO PRIMARY KEY (nombreEstilo);

-- CRUD FACTURA --
ALTER TABLE FACTURA
ADD CONSTRAINT PK_FACTURA PRIMARY KEY (numero);

-- CRUD CAMPANA --
ALTER TABLE CAMPANA
ADD CONSTRAINT PK_CAMPANA PRIMARY KEY (idCampana);

-- CRUD ANUNCIO --
ALTER TABLE ANUNCIO
ADD CONSTRAINT PK_ANUNCIO PRIMARY KEY (codigo);

-- CRUD BASICO --
ALTER TABLE BASICO
ADD CONSTRAINT PK_BASICO PRIMARY KEY (nombre);

-- CRUD CLIENTE --
ALTER TABLE CLIENTE
ADD CONSTRAINT PK_CLIENTE PRIMARY KEY (cedula);

-- CRUD FISICO --
ALTER TABLE FISICO
ADD CONSTRAINT PK_FISICO PRIMARY KEY (idAnuncioFisico);

-- CRUD DIGITAL --
ALTER TABLE DIGITAL
ADD CONSTRAINT PK_DIGITAL PRIMARY KEY (idDigital);

-- CRUD TELEFONO --
ALTER TABLE TELEFONO
ADD CONSTRAINT PK_TELEFONO PRIMARY KEY (cedula);

-- CRUD SEPIDEN --
ALTER TABLE SEPIDEN
ADD CONSTRAINT PK_SEPIDEN PRIMARY KEY (idSePiden);

-- CRUD SEVENDEEN--
ALTER TABLE SEVENDEEN
ADD CONSTRAINT PK_SEVENDEEN PRIMARY KEY (idSeVendeEn);

-- CRUD INFORMACION --
ALTER TABLE INFORMACION 
ADD CONSTRAINT PK_INFORMACION  PRIMARY KEY (idInformacion);

-- CICLO 1: Unicas --
-- CRUD FACTURA --
ALTER TABLE FACTURA
ADD CONSTRAINT UK_FACTURA_boleta UNIQUE (boleta);

-- CRUD CAMPANA --
ALTER TABLE CAMPANA
ADD CONSTRAINT UK_CAMPANA_nombreCampana UNIQUE (nombreCampana);

-- CICLO 1: Foráneas --
ALTER TABLE FACTURA
ADD CONSTRAINT FK_FACTURA_ESTILO
FOREIGN KEY (estiloNombre) REFERENCES ESTILO(nombreEstilo);

ALTER TABLE FACTURA
ADD CONSTRAINT FK_FACTURA_CLIENTE
FOREIGN KEY (destinatarioCedula) REFERENCES CLIENTE(cedula); 

ALTER TABLE SEPIDEN
ADD CONSTRAINT FK_SEPIDEN_FACTURA
FOREIGN KEY (numeroFactura) REFERENCES FACTURA(numero);

ALTER TABLE SEPIDEN
ADD CONSTRAINT FK_SEPIDEN_BASICO
FOREIGN KEY (nombreBas) REFERENCES BASICO(nombre);

ALTER TABLE INFORMACION
ADD CONSTRAINT FK_INFORMACION_BASICO
FOREIGN KEY (productoBasico) REFERENCES BASICO(nombre);

ALTER TABLE FACTURA
ADD CONSTRAINT FK_FACTURA_DESAYUNO
FOREIGN KEY (nombreDesayuno) REFERENCES DESAYUNO(nombre);
--
ALTER TABLE BASICO
ADD CONSTRAINT FK_BASICO_PRODUCTO
FOREIGN KEY (nombre) REFERENCES PRODUCTO(nombre);

ALTER TABLE INFORMACION
ADD CONSTRAINT FK_INFORMACION_BASICO
FOREIGN KEY (nombreDesayuno) REFERENCES DESAYUNO(nombre);

ALTER TABLE SEVENDEEN
ADD CONSTRAINT FK_SEVENDEEN_ESTILO
FOREIGN KEY (nombreEstilo) REFERENCES ESTILO(nombreEstilo);

ALTER TABLE SEVENDEEN
ADD CONSTRAINT FK_SEVENDEEN_DESAYUNO
FOREIGN KEY (nombreDesayuno) REFERENCES DESAYUNO(nombre);

ALTER TABLE DESAYUNO
ADD CONSTRAINT FK_DESAYUNO_PRODUCTO
FOREIGN KEY (nombre) REFERENCES PRODUCTO(nombre);

ALTER TABLE CAMPANA
ADD CONSTRAINT FK_CAMPANA_PRODUCTO
FOREIGN KEY (descripccion) REFERENCES PRODUCTO(nombre);

ALTER TABLE ANUNCIO
ADD CONSTRAINT FK_ANUNCIO_CAMPANA
FOREIGN KEY (idCampañasAnuncios) REFERENCES CAMPANA(idCampana);

ALTER TABLE DIGITAL
ADD CONSTRAINT FK_DIGITAL_ANUNCIO
FOREIGN KEY (idDigital) REFERENCES ANUNCIO(codigo);

ALTER TABLE FISICO
ADD CONSTRAINT FK_FISICO_ANUNCIO
FOREIGN KEY (idAnuncioFisico) REFERENCES ANUNCIO(codigo);

--CICLO 1: PoblarNoOK (2)--

/*Deseamos validar que el precio recibe valores negativos 
Esta protegida por la restriccion CK_PRODUCTO_precio */
INSERT INTO PRODUCTO (nombre, precio) 
VALUES ('Fresa', -9000);

/*Recibe correos sin @ 
Esta protegida por la restriccion CK_CLIENTE_correo */
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) 
VALUES (1053328359, 'Normal', 30,'Calle #1-5', 3222268079, 'mavelu04gmail.com' );

/*Recibe la cadena - en una columna que solo tiene enteros
Esta protegida por CK_FACTURA_unidades */
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) 
VALUES ('diezmillonesnovecientostreinta', 'Normal', 30,'Calle #12-5', 3222268079, 'mavelu04@gmail.com');

--D. Construcción: protegiendo 3 --
/*Deseamos validar que el nombre recibe otros estilos
Esta protegida por la restriccion CK_ESTILO_NOMBRE */
INSERT INTO ESTILO (nombre, numeroFactura, descripccion)
VALUES ('Simple', 10485438, 'Al gusto del consumidor'); 

/*Deseamos validar que la urr funciona, el tipo de ruta de archivo y el formato
Esta protegida por la restriccion CK_DIGITAL_rutaArchivos,CK_DIGITAL_formato,CK_DIGITAL_UURL */
INSERT INTO DIGITAL (uurl, especificacion, idAnuncioDigital)
VALUES('www.DesayunosDel.com', 'muchos alimentos y colores', 12345 )

/* Deseamos validar el porcentaje de descuento
Esta protegida por la restriccion de CK_CLIENTE_descuento*/
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo)
VALUES (1053467789, 'Normal', 1000 ,'Carrera #127-5', 3220993807, 'lulo04@gmail.com' );

-- CICLO 1: el estilo con mas compras --

SELECT nombreDesayuno, SUM(unidades) AS total_unidades_vendidas
FROM FACTURA
GROUP BY nombreDesayuno
ORDER BY total_unidades_vendidas DESC

-- Consulta propia: ¿Cuales son los codigos y titulos de las campanas? --

SELECT codigo, tituloCampana
FROM CAMPANA

-- Mokarro --
-- CRUD PRODUCTO --
insert into PRODUCTO (nombre, precio) values ('Yogur', 6200);
insert into PRODUCTO (nombre, precio) values ('Avena', 1181);
insert into PRODUCTO (nombre, precio) values ('Pan', 381);
insert into PRODUCTO (nombre, precio) values ('Jugos', 7875);
insert into PRODUCTO (nombre, precio) values ('Goma', 8720);
insert into PRODUCTO (nombre, precio) values ('Dona', 4262);
insert into PRODUCTO (nombre, precio) values ('Malta', 545);
insert into PRODUCTO (nombre, precio) values ('Fresa', 4852);
insert into PRODUCTO (nombre, precio) values ('Fruna', 3676);
insert into PRODUCTO (nombre, precio) values ('Oblea', 7098);

-- CRUD DESAYUNO --
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Ingles', 585138, 169433, 'Cartas', 1);
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Frances', 49336, 423847, 'Bombas blancas', 2);
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Champagne', 586424, 35178, 'Bombas azules', 3);
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Frances', 323500, 560914, 'Cintas', 3);
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Champagne', 508824, 486755, 'Cartas', 2);
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Ingles', 429547, 376675, 'Muñeco', 2);
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Frances', 284682, 528878, 'Cartas', 2);
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Champagne', 386297, 62136, 'Cintas', 3);
insert into DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) values ('Champagne', 98742, 201117, 'Bombas naranjas', 3);

-- CRUD ESTILO --
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Normal', 45740, 'en bandejas, platos y pocillos de carton y servilletas de papel.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Normal', 9187, 'en bandejas, platos y pocillos de carton y servilletas de papel.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Normal', 5162, 'en bandejas, platos y pocillos de carton y servilletas de papel.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Normal', 7700, 'en bandejas, platos y pocillos de carton y servilletas de papel.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Normal', 51514, 'en bandejas, platos y pocillos de carton y servilletas de papel.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Lujo', 9349, 'en bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Lujo', 19785, 'en bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Lujo', 19041, 'en bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Lujo', 35373, 'en bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.');
insert into ESTILO (nombre, numeroFactura, descripccion) values ('Lujo', 28424, 'en bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.');

-- CRUD FACTURA --
insert into FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (21376, 35189675, 10616486, 'Simple', 'Ingles', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 15367, 'E', 63307);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (13047, 764176056, 465449608, 'Lujo', 'Frances' TO_DATE('2025-03-10', 'YYYY-MM-DD'), 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 42730, 'E', 22920);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (31374, 992969645, 370772397, 'Simple', 'Champagne', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 1, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 30913, 'E', 46367);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (25800, 122149965, 650165227, 'Simple', 'Champagne', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 29246, 'E', 7333);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (30588, 132640169, 749069142, 'Simple', 'Champagne', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 1, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 48310, 'E', 75871);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (20962, 355499551, 76820202, 'Lujo', 'Ingles', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 43692, 'P', 62673);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (25962, 599083723, 431626357, 'Lujo', 'Ingles', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 26941, 'P', 18221);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (53571, 261742713, 139420408, 'Lujo', 'Frances', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 66564, 'P', 48640);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (48391, 965976316, 159759725, 'Lujo', 'Frances', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 62511, 'P', 79460);
insert into FACTURA (numero, numeroComprador, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (56821, 784993856, 558518343, 'Lujo', 'Frances', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 1, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 43463, 'P', 60679);

-- CRUD CAMPANA --
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (6, 'Yogur', 350, 'Madrugando', 'Promocion de desayuno sencillo', 'Champagne', 181873, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 6);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (9, 'Yogur', 974, 'Madrugando', 'Promocion de desayuno sencillo', 'Champagne', 163714, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 2);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (6, 'Yogur', 1268, 'Madrugando', 'Promocion de desayuno sencillo', 'Champagne', 287790, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 4);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (6, 'Yogur', 1023, 'Madrugando', 'Promocion de desayuno sencillo', 'Champagne', 253717, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 3);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (9, 'Yogur', 928, 'Madrugando', 'Promocion de desayuno sencillo', 'Champagne', 172050, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 2);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (5, 'Jugos', 1770, 'Deli Delicias', 'Promocion de desayuno normal', 'Frances', 256376, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 6);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (9, 'Jugos', 1849, 'Deli Delicias', 'Promocion de desayuno normal', 'Frances', 258017, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 2);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (9, 'Jugos', 1760, 'Deli Delicias', 'Promocion de desayuno normal', 'Frances', 275364, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 3);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (3, 'Jugos', 1456, 'Deli Delicias', 'Promocion de desayuno normal', 'Frances', 203236, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 6);
insert into CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) values (2, 'Jugos', 1680, 'Deli Delicias', 'Promocion de desayuno normal', 'Frances', 40265, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 4);

-- CRUD ANUNCIO --
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (304, 'Deli Delicias', 'Deli Delicias', TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-04-03', 'YYYY-MM-DD'), 384443, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (384, 'Deli Delicias', 'Deli Delicias', TO_DATE('2025-02-02', 'YYYY-MM-DD'), TO_DATE('2025-11-02', 'YYYY-MM-DD'), 823609, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (403, 'Deli Delicias', 'Deli Delicias', TO_DATE('2025-04-01', 'YYYY-MM-DD'), TO_DATE('2025-07-04', 'YYYY-MM-DD'), 508815, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (821, 'Deli Delicias', 'Deli Delicias', TO_DATE('2025-12-03', 'YYYY-MM-DD'), TO_DATE('2025-06-05', 'YYYY-MM-DD'), 448009, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (473, 'Deli Delicias', 'Deli Delicias', TO_DATE('2025-06-06', 'YYYY-MM-DD'), TO_DATE('2025-06-07', 'YYYY-MM-DD'), 716479, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (1751, 'Mananitas', 'Mananitas', TO_DATE('2025-01-01', 'YYYY-MM-DD'), TO_DATE('2025-05-01', 'YYYY-MM-DD'), 481339, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (1938, 'Mananitas', 'Mananitas', TO_DATE('2025-12-02', 'YYYY-MM-DD'), TO_DATE('2025-12-03', 'YYYY-MM-DD'), 608634, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (986, 'Mananitas', 'Mananitas', TO_DATE('2025-11-06', 'YYYY-MM-DD'), TO_DATE('2025-09-09', 'YYYY-MM-DD'), 218360, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (1611, 'Mananitas', 'Mananitas', TO_DATE('2025-01-05', 'YYYY-MM-DD'), TO_DATE('2025-04-10', 'YYYY-MM-DD'), 205681, 'F');
insert into ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) values (1558, 'Mananitas', 'Mananitas', TO_DATE('2025-09-09', 'YYYY-MM-DD'), TO_DATE('2025-03-09', 'YYYY-MM-DD'), 377372, 'F');

-- CRUD BASICO --
insert into BASICO (nombre, descripccion) values ('frances', 'Milo');
insert into BASICO (nombre, descripccion) values ('ingles', 'Jugos');
insert into BASICO (nombre, descripccion) values ('Champagne', 'Fruna');
insert into BASICO (nombre, descripccion) values ('frances', 'Lulo');
insert into BASICO (nombre, descripccion) values ('Champagne', 'Flor');
insert into BASICO (nombre, descripccion) values ('frances', 'Pan');
insert into BASICO (nombre, descripccion) values ('ingles', 'Milo');
insert into BASICO (nombre, descripccion) values ('ingles', 'Fruna');
insert into BASICO (nombre, descripccion) values ('Champagne', 'Lulo');
insert into BASICO (nombre, descripccion) values ('frances', 'Flor');

-- CRUD CLIENTE --
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (895168708, 'Normal', 2, 'Calle 49-18', 531686816, 'bases04@gmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (585875837, 'Normal', 17, 'Calle 69-25', 55194836, 'hola21@gmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (136839041, 'Normal', 25, 'Calle 19-58', 603683339, 'campana22@ngmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (659952432, 'Normal', 38, 'Calle 10-10', 884013475, 'cliente10@gmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (176496846, 'Normal', 50, 'Calle 12-36', 1476874667, 'deivid55@gmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (953713093, 'Lujo', 86, 'Calle 50-73', 1195434784, 'usuario32@gmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (846257086, 'Lujo', 93, 'Calle 12-39', 2470363382, 'luiza78@gmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (84426779, 'Lujo', 93, 'Calle 15-75', 453145340, 'sistema32@gmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (398997943, 'Lujo', 64, 'Calle 23-31', 2393474225, 'usuario01@gmail.com');
insert into CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) values (203234241, 'Lujo', 37, 'Calle 46-55', 1583087715, 'bases99@gmail.com');

-- CRUD FISICO --
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #12-5', '2mX9m', 'lr104239');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #12-5', '6mX2m', 'lr105649');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #12-5', '5mX4m', 'lr107869');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #12-5', '7mX3m', 'lr103429');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #12-5', '8mX9m', 'lr108649');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #46-3', '4cmX7cm', 'lv12139');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #46-3', '3cmX3cm', 'lv18439');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #46-3', '5cmX4cm', 'lv19659');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #46-3', '7cmX10cm', 'lv11659');
insert into FISICO (direccion, dimensionAnuncio, idAnuncioFisico) values ('C #46-3', '9cmX6cm', 'lv18239');

-- CRUD DIGITAL --
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando1.com', 'Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos', 'Imagen', 'i.pdf', 79406);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando1.com', 'Fondo pixeleado ofertando los desayunos', 'Imagen', 'i.pdf', 73730);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando1.com', 'Personas disfrutando de un desayuno mostrando los desayunos y descuentos', 'Imagen', 'i.pdf', 60154);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando1.com', 'Chef preparando el desayuno y mostrando los descuentos', 'Imagen', 'i.pdf', 65373);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando1.com', 'Niños pidiendo los desayunos y un panadero mostrando los descuentos', 'Imagen', 'i.pdf', 89826);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando3.com', 'Imagenes ilustrativas mostrando los desayunos y descuentos', 'Imagen', 'i.jpg', 11153);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando3.com', 'Colores mostrando la personalidad de cada desayuno y sus descuentos', 'Imagen', 'i.jpg', 40505);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando3.com', 'Personas en un picnic disfrutando del desayuno', 'Imagen', 'i.jpg', 61291);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando3.com', 'Persona dando el desayuno a quien lo recibe', 'Imagen', 'i.jpg', 53590);
insert into DIGITAL (uurl, especificacion, formato, rutaArchivos, idAnuncioDigital) values ('www.manana_madrugando3.com', 'Señoras mostrando a sus vecinas los desayunos y los descuentos', 'Imagen', 'i.jpg', 17538);

-- CRUD TELEFONO --
insert into TELEFONO (cedula, telefonos) values (709001525, 987091191);
insert into TELEFONO (cedula, telefonos) values (388584375, 395398474);
insert into TELEFONO (cedula, telefonos) values (40907731, 727809898);
insert into TELEFONO (cedula, telefonos) values (482994696, 989992007);
insert into TELEFONO (cedula, telefonos) values (741066192, 775086233);
insert into TELEFONO (cedula, telefonos) values (397242198, 955727872);
insert into TELEFONO (cedula, telefonos) values (153701740, 777850887);
insert into TELEFONO (cedula, telefonos) values (165932814, 289294333);
insert into TELEFONO (cedula, telefonos) values (633847474, 522903297);
insert into TELEFONO (cedula, telefonos) values (15177593, 278258907);

-- CRUD SEPIDEN --
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (112, 27732, 'Champagne', 2);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (475, 1369, 'Champagne', 1);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (413, 56271, 'Champagne', 1);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (899, 55089, 'Champagne', 3);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (75, 27382, 'Champagne', 4);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (301, 11988, 'frances', 3);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (194, 21362, 'frances', 4);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (355, 2889, 'frances', 1);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (756, 43760, 'frances', 4);
insert into SEPIDEN (idPedidos, numeroFactura, nombreBas, unidades) values (890, 387, 'frances', 1);

-- CRUD SEVENDEEN --
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (1998, 'Normal', 'Ingles', 39771);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (450, 'Normal', 'Ingles', 25194);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (583, 'Normal', 'Ingles', 11324);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (3516, 'Normal', 'Ingles', 17122);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (2993, 'Normal', 'Ingles', 17701);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (2108, 'Lujo', 'Champagne', 45913);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (3483, 'Lujo', 'Champagne', 22000);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (819, 'Lujo', 'Champagne', 27202);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (3560, 'Lujo', 'Champagne', 30783);
insert into SEVENDEEN (idVentas, nombreEstilo, nombreDesayuno, precio) values (2391, 'Lujo', 'Champagne', 42272);

-- Tuplas --
-- Caso 1: La venta se registra con datos mínimos: el número, la fecha y el estado se generan automaticamente. --
-- Tuplas --
ALTER TABLE FACTURAS
ADD CONSTRAINT CK_FACTURA_hora
CHECK (hora LIKE '__:__' AND hora >= '05:00' AND hora <= '12:30' AND SUBSTR(hora, 4, 2) IN ('00','30'));

ALTER TABLE FACTURAS
ADD CONSTRAINT CK_FACTURA_estado
CHECK (estado IN ('N', 'B', 'P', 'E'));

-- TuplasOK --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (4567, 123768574, 3476342316, 'Simple', 'Frances', TO_DATE('2025-05-2', 'YYYY-MM-DD'),'DOMICILIO', 1, TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), 'Motivo: dia de la madre, Texto: Madre hermosa, espero que este regalo te guste', 30000, 'P', 80500);

-- TuplasNoOK --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (1234, 479584289, 3578899564, 'Normal', 'Champagne', TO_DATE('2025-05-2', 'YYYY-MM-DD'),'DOMICILIO', 1, TO_TIMESTAMP('13:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: Madre hermosa, espero que este regalo te guste', 20000, 'R', 78572);

-- Caso 2: Si no se indica quien es destinatario se asume que es el mismo cliente. --
-- Tuplas --
ALTER TABLE CLIENTES
ADD CONSTRAINT CK_cedulaCliente
CHECK (cedula > 0);

-- TuplasOK --
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (987654321, 'Normal', 30,'Calle #12-5', 'mavelu04@gmail.com');

--TuplasNoOK--
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (-987654321, 'Normal', 30,'Calle #12-5', 'mavelu04@gmail.com');

-- Caso 3: El destinatario debe tener necesariamente dirección para hacer la entrega. --
-- Tuplas --
ALTER TABLE CLIENTES
ADD CONSTRAINT CK_direccion CHECK (direccion IS NOT NULL AND direccion <> '');

-- TuplasOK --
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (8819325323, 'Lujo', 15, 'Calle #68-2', 'basess04@gmail.com');

-- TuplasNoOK --
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (8819325323, 'Lujo', 15, NULL, 'basess04@gmail.com');

-- Caso 4: El cliente debe indicar el desayuno seleccionado, el número de unidades y el estilo deseado. El estilo debe ser válido para ese desayuno. --
-- Tuplas --
ALTER TABLE ESTILO
ADD CONSTRAINT CK_estilo_nombre
CHECK (nombreEstilo IN ('Lujo', 'Normal', 'Simple'));

ALTER TABLE FACTURA
ADD CONSTRAINT CK_unidades
CHECK (unidades >= 0);

ALTER TABLE PRODUCTO
ADD CONSTRAINT CK_nombre
CHECK (nombreDesayuno IN ('Yogur', 'Pan', 'Jugos'));

-- TuplasOK --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (1023, 4791556565, 3252352366, 'Lujo', 'Champagne', TO_DATE('2025-05-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: amor mio, espero que este regalo te guste', 40000, 'P', 523412);

-- TuplasNoOK --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (1023, 4791556565, 3252352366, 'Lujo', 'Champagne', TO_DATE('2025-05-10', 'YYYY-MM-DD'), 'DOMICILIO', -2, TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: amor mio, espero que este regalo te guste', 40000, 'P', 523412);

-- Caso 5: Puede incluir todos los extras que desee. --

-- Acciones --
-- No se pueden realizar acciones --

-- Caso 6: El total se calcula considerando el precio de los diferentes productos incluyendo el recargo por estilo. --
-- Tuplas --
-- No se puede debido a que el total se da automaticamente con los datos del pedido --

-- Caso 7: Puede cambiar el pagado, sólo si es contra entrega. --
-- Tuplas --
-- Esta tupla ya se realizó anteriormente -- 

-- Caso 8: Las ventas no se pueden eliminar --
-- Tuplas --
--No se puede realizar, puesto que esto no afecta a las tablas --

-- Caso 9: El código del anuncio debe ser automatizado. --
-- Tuplas --
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_codigo
CHECK ((codigo LIKE 'F____' OR codigo LIKE 'D____') AND LENGTH(codigo) = 10);

--TuplasOK--
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado,idCampañasAnuncios)
VALUES ('F1007', 'ComiditaSabrosona', TO_DATE('2024-03-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F', 10005);

--TuplasNoOK--
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado,idCampañasAnuncios)
VALUES ('M1007', 'ComiditaSabrosona', TO_DATE('2024-03-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F', 10005);

-- Caso 10: Si el anuncio no tiene fecha de inicio, se asignará la fecha del sistema.--
-- Tuplas --
-- No se da ya que habria una alteracion con el disparador -- 

-- Caso 11: La fecha de fin no puede ser mayor a la del fin de la campaña.--
-- Tuplas --
-- No se puede realizar ya que los datos corresponden a distintas tablas. --

-- Caso 12: El costo no debe hacer que se supere el presupuesto de la campaña. --
-- Tuplas --
-- No se puede realizar ya que los datos necesarios corresponden a tablas diferentes --

-- Caso 13: No es posible modificar anuncios que han finalizado o cancelado. --
-- No se puede hacer debido a que el check no puede acceder a anteriores valores --

-- Caso 14: El único dato a modificar es el estado, las dimensiones del anuncio físico y la especificación técnica del digital.--
-- Tuplas --
-- No se puede porque no se puede restringir la modificacion de columnas --

-- Caso 15: Los anuncios no se pueden eliminar si está asociado a una campaña activa.--
--Tuplas--
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_estado
CHECK (estado IN ('Activo', 'Cancelado'));

--TuplasOK--
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('M1001', 'Madrugando' , TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'Activo', 10001);

--TuplasNoOK--
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado,idCampañasAnuncios)
VALUES ('F1001', 'Madrugando' , TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'Eliminado', 10001);

-- Atributos --
--ACCIONES--

ALTER TABLE FACTURA DROP CONSTRAINT FK_FACTURA_ESTILO;
ALTER TABLE FACTURA ADD CONSTRAINT FK_FACTURA_ESTILO FOREIGN KEY (estiloNombre) REFERENCES ESTILO(nombreEstilo) ON DELETE CASCADE;

ALTER TABLE FACTURA DROP CONSTRAINT FK_FACTURA_CLIENTE;
ALTER TABLE FACTURA ADD CONSTRAINT FK_FACTURA_CLIENTE FOREIGN KEY (compradorCedula) REFERENCES CLIENTE(cedula)ON DELETE CASCADE;

ALTER TABLE FACTURA DROP CONSTRAINT FK_FACTURA_CLIENTE;
ALTER TABLE FACTURA ADD CONSTRAINT FK_FACTURA_CLIENTE FOREIGN KEY (destinatarioCedula) REFERENCES CLIENTE(cedula)ON DELETE CASCADE;

ALTER TABLE FACTURA DROP CONSTRAINT FK_FACTURA_DESAYUNO;
ALTER TABLE FACTURA ADD CONSTRAINT FK_FACTURA_DESAYUNO FOREIGN KEY (nombreDesayuno) REFERENCES DESAYUNO(nombre)ON DELETE CASCADE;

ALTER TABLE ANUNCIO DROP CONSTRAINT FK_ANUNCIO_CAMPANA;
ALTER TABLE ANUNCIO ADD CONSTRAINT FK_ANUNCIO_CAMPANA FOREIGN KEY (idCampañasAnuncios) REFERENCES CAMPANA(idCampana)ON DELETE CASCADE;

ALTER TABLE DIGITAL DROP CONSTRAINT FK_DIGITAL_ANUNCIO;
ALTER TABLE DIGITAL ADD CONSTRAINT FK_DIGITAL_ANUNCIO FOREIGN KEY (idDigitales) REFERENCES ANUNCIO(codigo)ON DELETE CASCADE;

ALTER TABLE FISICO DROP CONSTRAINT FK_FISICO_ANUNCIO;
ALTER TABLE FISICO ADD CONSTRAINT FK_FISICO_ANUNCIO FOREIGN KEY (idFisico) REFERENCES ANUNCIO(codigo) ON DELETE CASCADE;

-- AccionesOK --
-- Cascade --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (13579, 1051502998, 1051502554, 'Lujo','Frances' ,TO_DATE('2025-03-27', 'YYYY-MM-DD'),'DOMICILIO', 1, TO_TIMESTAMP('18:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 294302);

INSERT INTO ESTILO (nombreEstilo, numeroFactura, descripcion)
VALUES ('Lujo', 13579, 'Bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.');

INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (1051502998, 'Lujo', 15 ,'CALLE #18 #1', 'luisJ09@gmail.com');

INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo)
VALUES ('Ingles','Bombas negras',12345, 1);

INSERT INTO CAMPANA (idCampana, nombreCampana, descripcion, presupuesto, fechaInicio, duracion)
VALUES (9, 'Comer Deli', 'Desayunos DELICIOSOS en Manitas', 1500000.00, TO_DATE('2025-02-02', 'YYYY-MM-DD'), 6);

INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado,idCampañasAnuncios)
VALUES (1001, 'COMER DELI' , TO_DATE('2025-02-02', 'YYYY-MM-DD'), TO_DATE('2025-08-02', 'YYYY-MM-DD'), 800000, 'P',9);

INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico)
VALUES ('CALLE #1-7','4X6', '104639');

INSERT INTO DIGITAL (uurl, especificacion, idDigitales)
VALUES ('www.manana_madrugando1.com', 'Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos', 1001);

DELETE FROM ESTILO WHERE nombreEstilo = 'Lujo';
DELETE FROM ESTILO WHERE numeroFactura = 13579;
DELETE FROM CLIENTE WHERE cedula = 1051502998;
DELETE FROM DESAYUNO WHERE nombre = 'Ingles';
DELETE FROM CAMPANA WHERE idCampana = 9;
UPDATE CAMPANA SET idCampana = 10 WHERE idCampana = 9;

-- SET NULL --
ALTER TABLE FACTURA DROP CONSTRAINT FK_FACTURA_ESTILO;
ALTER TABLE FACTURA ADD CONSTRAINT FK_FACTURA_ESTILO FOREIGN KEY (estiloNombre) REFERENCES ESTILO(nombreEstilo) ON DELETE SET NULL;

ALTER TABLE FACTURA DROP CONSTRAINT FK_FACTURA_CLIENTE;
ALTER TABLE FACTURA ADD CONSTRAINT FK_FACTURA_CLIENTE FOREIGN KEY (compradorCedula) REFERENCES CLIENTE(cedula)ON DELETE SET NULL;

ALTER TABLE FACTURA DROP CONSTRAINT FK_FACTURA_CLIENTE;
ALTER TABLE FACTURA ADD CONSTRAINT FK_FACTURA_CLIENTE FOREIGN KEY (destinatarioCedula) REFERENCES CLIENTE(cedula)ON DELETE SET NULL;

ALTER TABLE FACTURA DROP CONSTRAINT FK_FACTURA_DESAYUNO;
ALTER TABLE FACTURA ADD CONSTRAINT FK_FACTURA_DESAYUNO FOREIGN KEY (nombreDesayuno) REFERENCES DESAYUNO(nombre)ON DELETE SET NULL;

ALTER TABLE ANUNCIO DROP CONSTRAINT FK_ANUNCIO_CAMPANA;
ALTER TABLE ANUNCIO ADD CONSTRAINT FK_ANUNCIO_CAMPANA FOREIGN KEY (idCampañasAnuncios) REFERENCES CAMPANA(idCampana)ON DELETE SET NULL;

ALTER TABLE DIGITAL DROP CONSTRAINT FK_DIGITAL_ANUNCIO;
ALTER TABLE DIGITAL ADD CONSTRAINT FK_DIGITAL_ANUNCIO FOREIGN KEY (idDigitales) REFERENCES ANUNCIO(codigo)ON DELETE SET NULL;

ALTER TABLE FISICO DROP CONSTRAINT FK_FISICO_ANUNCIO;
ALTER TABLE FISICO ADD CONSTRAINT FK_FISICO_ANUNCIO FOREIGN KEY (idFisico) REFERENCES ANUNCIO(codigo) ON DELETE SET NULL;

-- INSERT --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (13579, 1051502998, 1051502554, 'Lujo','Frances' ,TO_DATE('2025-03-27', 'YYYY-MM-DD'),'DOMICILIO', 1, TO_TIMESTAMP('18:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 294302);

INSERT INTO ESTILO (nombreEstilo, numeroFactura, descripcion)
VALUES ('Lujo', 13579, 'Bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.');

INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo)
VALUES (1051502998, 'Lujo', 15 ,'CALLE #18 #1', 'luisJ09@gmail.com');

INSERT INTO DESAYUNO (nombre, decoracion, Persona, recargo)
VALUES ('Frances','Bombas negras',12345, 1);

INSERT INTO CAMPANA (idCampana, nombreCampana, descripcion, presupuesto, fechaInicio, duracion)
VALUES ('9', 'Comer Deli', 'Desayunos DELICIOSOS en Manitas', 1500000.00, TO_DATE('2025-02-02', 'YYYY-MM-DD'), 6);

INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado,idCampañasAnuncios)
VALUES ('1001', 'COMER DELI' , TO_DATE('2025-02-02', 'YYYY-MM-DD'), TO_DATE('2025-08-02', 'YYYY-MM-DD'), 800000, 'P',9);

INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico)
VALUES ('CALLE #1-7','4X6', 1001);

INSERT INTO DIGITAL (uurl, especificacion, idDigitales)
VALUES ('www.manana_madrugando1.com', 'Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos', 1001);

DELETE FROM ESTILO WHERE nombreEstilo = 'Lujo';
DELETE FROM ESTILO WHERE numeroFactura = 13579;
DELETE FROM CLIENTE WHERE cedula = 1051502998;
DELETE FROM DESAYUNO WHERE nombre = 'Ingles';
DELETE FROM CAMPANA WHERE idCampana = 9;

-- Disparadores --
-- Caso 1: La venta se registra con datos mínimos: el número, la fecha y el estado se generan automaticamente. --
CREATE OR REPLACE TRIGGER TR_FACTURAMINIMO_BI
BEFORE INSERT ON FACTURA
FOR EACH ROW
BEGIN
    SELECT NVL(MAX(numero), 0) + 1 INTO :NEW.numero FROM FACTURA;
    :NEW.fecha := SYSDATE;
    IF :NEW.estado IS NULL THEN
        :NEW.estado := 'N';
    END IF;
END;

-- DisparadoresOK --
INSERT INTO FACTURA(compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, entrega, unidades, hora, detalle, total, boleta)
VALUES(35189675, 987654321, 'Simple', 'Ingles', 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: abuelita, te quiero mucho', 15300, 63307);

-- DisparadoresNoOK --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (9876, 4791555677, 8819325323, 'Lujo', 'Frances', TO_DATE('2025-05-19', 'YYYY-MM-DD'),'DOMICILIO', 1 , TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: amor mio, espero que este regalo te guste', 30000, 'P', 43000);

-- Caso 2: Si no se indica quien es destinatario se asume que es el mismo cliente.  --
CREATE OR REPLACE TRIGGER TR_FACTURADESTINATARIO_BI
BEFORE INSERT ON FACTURA
FOR EACH ROW
BEGIN
    IF :NEW.destinatarioCedula IS NULL THEN
        :NEW.destinatarioCedula := :NEW.compradorCedula;
    END IF;
END;
-- DisparadoresOK --
INSERT INTO PRODUCTO (nombre, precio) 
VALUES ('Ingles', 15000);
INSERT INTO DESAYUNO (nombre, decoracion, persona,recargo)
VALUES ('Ingles', 'Cartas', 23, 10);
INSERT INTO ESTILO (nombreEstilo, numeroFactura, descripcion)
VALUES ('Simple', 521376, 'en bandejas, platos y pocillos de carton y servilletas de papel.');

INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) 
VALUES (521376, 35189675, NULL, 'Simple', 'Ingles', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 65000, 'E', 63307);

INSERT INTO PRODUCTO (nombre, precio) 
VALUES ('Ingles', 15000);
INSERT INTO DESAYUNO (nombre, decoracion, persona,recargo)
VALUES ('Ingles', 'Cartas', 23, 10);
INSERT INTO ESTILO (nombreEstilo, numeroFactura, descripcion)
VALUES ('Simple', 521376, 'en bandejas, platos y pocillos de carton y servilletas de papel.');

INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) 
VALUES (521376, 35189675, NULL, 'Simple', 'Ingles', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 65000, 'E', 63307);
--AQUI SE DEMUESTRA--
DELETE FROM FACTURA WHERE numero = 521376;
SELECT *
FROM FACTURA

INSERT INTO CAMPANA (idCampana, nombreCampana, descripcion, presupuesto, fechaInicio, duracion)
VALUES (6, 'Madrugando', 'Ingles', 1800000, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 6);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios ) 
VALUES (304, 'DELI DELICIAS', TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-12-01', 'YYYY-MM-DD'), 800000, 'E', 6);
INSERT INTO BASICO (nombre, descripccion) 
VALUES ('Ingles', 'Milo');
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, correo) 
VALUES (35189675, 'Juan Vera', 10, 'Calle 49-18', 'VeJuan04@gmail.com');
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico) 
VALUES ('C #12-5', '2mX9m', 304);
INSERT INTO DIGITAL (uurl, especificacion, idDigitales)
VALUES ('www.manana_madrugando1.com', 'Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos', 304);
INSERT INTO TELEFONO (cedula, telefonos) 
VALUES (35189675, 987091191);
INSERT INTO SEPIDEN (idSePiden, numeroFactura, nombreBas, unidades) 
VALUES (112, 521376, 'Ingles', 2);
INSERT INTO SEVENDEEN (idSeVendeEn, nombreEstilo, nombreDesayuno, precio) 
VALUES (1998, 'Simple', 'Ingles', 32500);

DROP TRIGGER TR_FACTURADESTINATARIO_BI

-- Caso 3: El destinatario debe tener necesariamente dirección para hacer la entrega.--
CREATE OR REPLACE TRIGGER TR_DESTINATARIODIRECCION_BI
BEFORE INSERT OR UPDATE ON FACTURA
FOR EACH ROW
DECLARE
    direccion VARCHAR(20);
BEGIN
    IF :NEW.destinatarioCedula IS NOT NULL THEN
        SELECT direccion INTO v_direccion
        FROM CLIENTE
        WHERE cedula = :NEW.numeroDestinario;
    
    IF direccion IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20002,'no hay direcciones registradas' )
    END IF;
END;

-- DisparadoresOK --

SELECT *
FROM CLIENTE

SELECT *
FROM FACTURA

SELECT * FROM CLIENTE WHERE cedula = 35189675;
UPDATE FACTURA SET destinatarioCedula = NULL WHERE numero = 521376;
UPDATE CLIENTE SET direccion = NULL WHERE cedula = 35189675;

UPDATE FACTURA SET destinatarioCedula = 35189675 WHERE numero = 521376;

DROP TRIGGER TR_DESTINATARIODIRECCION_BI

-- Disparadores NoOK--

-- Caso 4: El cliente debe indicar el desayuno seleccionado, el número de unidades y el estilo deseado. El estilo debe ser válido para ese desayuno. -- 
CREATE OR REPLACE TRIGGER TR_FACTURAVALIDAR_BI
BEFORE INSERT ON FACTURA
FOR EACH ROW
BEGIN
    IF :NEW.unidades IS NULL THEN
        RAISE_APPLICATION_ERROR(-20003, 'Debe especificar las unidades');
    END IF;
    IF :NEW.estiloNombre IS NULL THEN
        RAISE_APPLICATION_ERROR(-20004, 'Debe especificar el estilo');
    END IF;
    IF :NEW.nombreDesayuno IS NULL THEN
        RAISE_APPLICATION_ERROR(-20005, 'Debe especificar el desayuno');
    END IF;
END;
-- DisparadorOK --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (5653, 1326435124, 1275443635, 'Simple','Ingles', TO_DATE('2025-03-10', 'YYYY-MM-DD'),'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querido padre, feliz cumpleanos', 90000, 'N', 294302);

-- DisparadorNoOK --
INSERT INTO FACTURA (numero, compradorCedula, destinatarioCedula, estiloNombre, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (9876, 4791555677, 8819325323, 'Normal', 'Ingles', TO_DATE('2025-05-19', 'YYYY-MM-DD'), 'DOMICILIO', 1, TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: amor mio, espero que este regalo te guste', 30000, 'P', 578912);

--Caso 5: El total se calcula considerando el precio de los diferentes productos incluyendo el recargo por estilo. --
CREATE OR REPLACE TRIGGER TR_CALCULARFACTURA_BI
BEFORE INSERT OR UPDATE ON FACTURA
FOR EACH ROW
DECLARE
    precioDesayuno DECIMAL(10, 2);
    recargoEstilo DECIMAL(10, 2);
    precioRecargo DECIMAL(10, 2);
BEGIN
    SELECT precio INTO precioDesayuno
    FROM SEVENDEEN
    WHERE nombreDesayuno = :NEW.nombreDesayuno
    AND nombreEstilo = :NEW.estiloNombre;
    
    SELECT recargo INTO recargoEstilo
    FROM DESAYUNO
    WHERE nombre = :NEW.nombreDesayuno;
    
    precioRecargo := precioDesayuno * (1 + recargoEstilo/100);
    :NEW.total := precioRecargo * :NEW.unidades;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'No se encontró el desayuno o estilo especificado');
    
END;

-- DisparadoresOK--
-- Consultar la factura recién insertada
SELECT nombreDesayuno, estiloNombre, unidades, total 
FROM FACTURA 
WHERE nombreDesayuno = 'Ingles' AND estiloNombre = 'Simple';

DROP TRIGGER TR_CALCULARFACTURA_BI


--Caso 6: Puede cambiar el pagado, solo si es contra entrega. --
CREATE OR REPLACE TRIGGER TR_VALIDAR_ESTADO_FACTURA
BEFORE UPDATE OF estado ON FACTURA
FOR EACH ROW
BEGIN
    -- Regla 1: Solo permitir cambiar a 'P' (Pagado) si es "CONTRA ENTREGA"
    IF :NEW.estado = 'P' AND :OLD.entrega != 'CONTRA ENTREGA' THEN
        RAISE_APPLICATION_ERROR(
            -20020, 
            'Solo se puede marcar como Pagado si la entrega es "CONTRA ENTREGA".'
        );
    END IF;

    -- Regla 2: Bloquear cambios de estado desde 'P' (Pagado) a cualquier otro
    IF :OLD.estado = 'P' AND :NEW.estado != 'P' THEN
        RAISE_APPLICATION_ERROR(
            -20021,
            'No se puede modificar el estado de una factura ya Pagada.'
        );
    END IF;
END;
/
-- DISPARADORES OK--
UPDATE FACTURA SET entrega = 'CONTRA ENTREGA' WHERE numero = 521376;
UPDATE FACTURA  SET estado = 'P' WHERE numero = 521376;

--DISPARADORES NOOK--
--FALLA PORQUE ENTREGA ES DOMICILIO--
UPDATE FACTURA SET entrega = 'DOMICILIO' WHERE numero = 521376;
UPDATE FACTURA SET estado = 'P' WHERE numero = 521376;

DROP TRIGGER TR_VALIDAR_ESTADO_FACTURA_BU

-- Caso 9: Las ventas no se pueden eliminar. --
CREATE OR REPLACE TRIGGER TR_FACTURANOELIMINARVENTAS_BI
AFTER DELETE ON FACTURA
FOR EACH ROW
BEGIN
    RAISE_APPLICATION_ERROR(-20006, 'Las ventas no se pueden eliminar');
END;

-- DisparadoresOK --
DELETE FROM FACTURA WHERE numero = 9878;

--DisparadoresNoOK --
DELETE FROM FACTURA WHERE numero = 1263;

-- Caso 10: El código del anuncio debe ser automatizado. -- 
CREATE SEQUENCE ANUNCIO_SEQ
    START WITH 1000
    INCREMENT BY 4;
    
CREATE OR REPLACE TRIGGER TR_ANUNCIOAUTOMATIZACION_BI
BEFORE INSERT ON ANUNCIO
FOR EACH ROW
BEGIN
    :NEW.codigo := ANUNCIO_SEQ.NEXTVAL;
END;

-- DisparadoresOK --
INSERT INTO ANUNCIO (tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('Mananitas' , TO_DATE('2025-05-18', 'YYYY-MM-DD'), TO_DATE('2025-12-04', 'YYYY-MM-DD'), 1000000, 'F', 2);

-- DisparadoresNoOK --
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES (125326, 'Mananitas' , TO_DATE('2025-05-18', 'YYYY-MM-DD'), TO_DATE('2025-12-04', 'YYYY-MM-DD'), 1000000, 'F', 2);

-- Caso 11: Si el anuncio no tiene fecha de inicio, se asignará la fecha del sistema. --
CREATE OR REPLACE TRIGGER TR_FECHAANUNCIO_BI
BEFORE INSERT ON ANUNCIO
FOR EACH ROW
BEGIN
    IF :NEW.fechaInicio IS NULL THEN 
        :NEW.fechaInicio := SYSDATE;
    END IF;
END;

-- DisparadoresOK --
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado,idCampañasAnuncios)
VALUES ('F1005', 'Dulcesito', NULL, TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F', 10004);

--DISPARADORES NoOK--
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado,idCampañasAnuncios)
VALUES ('D1004', 'Delicias', TO_DATE('2024-09-23', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F', 10009);

-- Caso 12: La fecha de fin no puede ser mayor a la del fin de la campaña. -- 
CREATE OR REPLACE TRIGGER TR_NOFECHAMAYORCAMPANA_BI
BEFORE INSERT ON ANUNCIO
FOR EACH ROW
DECLARE
    finCampana DATE;
BEGIN
    SELECT MAX(finAnuncio) INTO finCampana
    FROM ANUNCIO
    WHERE idCampañasAnuncios = :NEW.idCampañasAnuncios;
    IF finCampana IS NOT NULL AND :NEW.finAnuncio > finCampana THEN
        RAISE_APPLICATION_ERROR(-20007, 'La fecha de fin no puede ser mayor a la del fin de la campaña.');
    END IF;
END;

-- DisparadoresOK --
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)
VALUES (10004, 'Cenas Rápidas', 'Promoción de desayunos después de las 7 am', 50000.00, TO_DATE('2023-07-15', 'YYYY-MM-DD'), 2);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('F1007', 'Cena Express', TO_DATE('2023-12-10', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), 800000, 'F', 10004);

-- DisparadoresNoOK --
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)
VALUES (10005, 'Desayunos Express', 'Promoción de desayunos después de las 7 am', 50000.00, TO_DATE('2023-12-24', 'YYYY-MM-DD'), 6);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('D1008', 'Desayunos Rápidos', TO_DATE('2023-11-07', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), 800000, 'F', 10005);

-- Caso 13: El costo no debe hacer que se supere el presupuesto de la campaña. -- 
CREATE OR REPLACE TRIGGER TR_COSTONOPRESUPUESTOCAMPANA_BI
BEFORE INSERT OR UPDATE ON CAMPANA
FOR EACH ROW
DECLARE
    costo_t NUMBER;
BEGIN
    SELECT COALESCE(SUM(costo), 0) INTO costo_t
    FROM ANUNCIO
    WHERE idCampañasAnuncios = :NEW.idCampana;
    IF costo_t > :NEW.presupuesto THEN
        RAISE_APPLICATION_ERROR(-20008, 'El costo no debe hacer que se supere el presupuesto de la campaña.');
    END IF;
END;

-- DisparadoresOK --
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)
VALUES (10013, 'DesayunoElChamo', 'Promociones todos los días', 50000.00, TO_DATE('2023-12-24', 'YYYY-MM-DD'), 8);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('D1008', 'Desayuno Energético', TO_DATE('2023-11-07', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), 30000.00, 'F', 10014);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('F1009', 'Desayuno Potente', TO_DATE('2023-11-07', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), 25000.00, 'F', 10014);

-- DisparadoresNoOK --
INSERT INTO CAMPANA (idCampana, nombreCampana, descripccion, presupuesto, fechaInicio, duracion)
VALUES (10012, 'DesayunoDel', 'Promociones todos los días', 8000.00, TO_DATE('2023-12-24', 'YYYY-MM-DD'), 8);
INSERT INTO ANUNCIO (codigo, tituloCampana, fechaInicio, finAnuncio, costo, estado, idCampañasAnuncios)
VALUES ('F1006', 'Desayunos Rápidos', TO_DATE('2023-11-07', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), 1000000, 'F', 10005);

-- Caso 14: No es posible modificar anuncios que han finalizado o cancelado. --
CREATE OR REPLACE TRIGGER TR_MOANUNCIOS_BI
BEFORE INSERT OR UPDATE ON ANUNCIO
FOR EACH ROW
BEGIN 
    IF OLD.estado = 'F' OR OLD.estado = 'C' THEN 
        RAISE_APPLICATION_ERROR(-20099, 'No es posible modificar anuncios que han finalizado o cancelado.');
    END IF;
END;

-- DisparadoresOK--

-- Debe ejecutarse correctamente
UPDATE ANUNCIO SET tituloCampana = 'ANUNCIO MODIFICADO' WHERE codigo = 304;


SELECT codigo, tituloCampana, estado 
FROM ANUNCIO
WHERE codigo = 304;

--DISPARADORES NOOK--

UPDATE ANUNCIO SET estado = 'F' WHERE codigo = 304;

UPDATE ANUNCIO SET costo =1300000 WHERE codigo = 304;


DROP TRIGGER TR_MOANUNCIOS_BI
-- Caso 15: El único dato a modificar es el estado, las dimensiones del anuncio físico y la especificación técnica del digital. --

CREATE OR REPLACE TRIGGER TR_MODATOSDIGITAL_BI
BEFORE INSERT OR UPDATE ON DIGITAL
FOR EACH ROW

BEGIN
    IF :NEW.uurl != :OLD.uurl OR :NEW.idDigitales != :OLD.idDigitales THEN
        RAISE_APPLICATION_ERROR(-20100, 'Solo se permite modificar la especificación técnica del anuncio digital');
    END IF;
END;


CREATE OR REPLACE TRIGGER TR_MODATOSFISICO_BI
BEFORE INSERT OR UPDATE ON FISICO
FOR EACH ROW

BEGIN 
    IF OLD.direccion != NEW.direccion OR OLD.idAnuncioFisico != NEW.idAnuncioFisico THEN
        RAISE_APPLICATION_ERROR(-20101, 'Solo se permite modificar las dimensiones del anuncio ');
    END IF;
END;

-- DisparadoresOK--
--esto se permite
UPDATE DIGITAL SET especificacion = 'Nueva especificación técnica' WHERE idDigitales = 304;
UPDATE FISICO SET dimensionAnuncio = '5mX4m' WHERE idAnuncioFisico = 304;

--dissparadorNOok--
--falla porque no se puede actualizar la uurl--
UPDATE DIGITAL SET UURL ='www.nUa-url.com' WHERE idDigitales  = 304;
UPDATE DIGITAL SET direccion ='calle 18C' WHERE idAnuncioFisico  = 304;

DROP TRIGGER R_MODATOSFISICO_BI

--Caso 16: Los anuncios no se pueden eliminar si está asociado a una campaña activa. --

CREATE OR REPLACE TRIGGER TR_ELANUNCIO_BD
BEFORE DELETE ON ANUNCIO
FOR EACH ROW
DECLARE
    campanaActiva NUMBER;
BEGIN

    SELECT COUNT(*) INTO campanaActiva
    FROM CAMPANA
    WHERE idCampana = :OLD.idCampañasAnuncios
    AND (fechaInicio <= SYSDATE AND (fechaInicio + duracion) >= SYSDATE);
    
    
    IF campanaActiva > 0 THEN
        RAISE_APPLICATION_ERROR(-20102, 'No se puede eliminar el anuncio porque está asociado a una campaña activa');
    END IF;
END;

INSERT INTO CAMPANA (idCampana, nombreCampana, descripcion, presupuesto, fechaInicio, duracion)
VALUES (10003, 'Deli Delicias', 'Promocion de desayuno normal', 15000.00, TO_DATE('2024-03-01', 'YYYY-MM-DD'), 4);

DROP TRIGGER TR_ELANUNCIO_BD

-- XDisparadores --
DROP TRIGGER TR_FACTURAMINIMO_BI
DROP TRIGGER TR_FACTURAVALIDAR_BI
DROP TRIGGER TR_FACTURANOELIMINARVENTAS_BI
DROP TRIGGER TR_ANUNCIOAUTOMATIZACION_BI
DROP TRIGGER TR_FECHAANUNCIO_BI
DROP TRIGGER TR_NOFECHAMAYORCAMPANA_BI
DROP TRIGGER TR_CAMPANA_BI
DROP TRIGGER TR_COSTONOPRESUPUESTOCAMPANA_BI
