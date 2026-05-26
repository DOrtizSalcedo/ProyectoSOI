--CICLO 1: Tablas --
CREATE TABLE PRODUCTO(
    nombre VARCHAR(5) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

CREATE TABLE DESAYUNO(
    nombre VARCHAR(50) NOT NULL,
    numeroFacturaPersona NUMBER(30) NOT NULL,
    numeroBasico NUMBER(20) NOT NULL,
    decoracion VARCHAR(20),
    persona NUMBER(3) NOT NULL
);

CREATE TABLE ESTILO(
    nombre VARCHAR(6) NOT NULL,
    numeroFactura NUMBER(30) NOT NULL,
    descripccion VARCHAR(100) NOT NULL
);

CREATE TABLE FACTURA(
    numero NUMBER(30) NOT NULL,
    numeroComprador  NUMBER(10) NOT NULL,
    numeroDestinario NUMBER(10) NOT NULL,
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
    idProducto VARCHAR(5) NOT NULL,
    idAnuncio NUMBER(10) NOT NULL,
    nombre VARCHAR(20) NOT NULL,
    descripccion VARCHAR(250) NOT NULL,
    producto VARCHAR(20) NOT NULL,
    presupuesto DECIMAL(10, 2) NOT NULL,
    fechaInicio  DATE,
    duracion NUMBER(2) 
);

CREATE TABLE ANUNCIO(
    codigo NUMBER(10) NOT NULL,
    campana CHAR(25) NOT NULL,
    tituloCampana VARCHAR(25) NOT NULL,
    fechaInicio DATE NOT NULL,
    finAnuncio DATE NOT NULL,
    costo DECIMAL(10, 2) NOT NULL,
    estado VARCHAR(10) NOT NULL
);

CREATE TABLE BASICO(
    nombre VARCHAR(50) NOT NULL,
    descripccion VARCHAR(10)
);

CREATE TABLE CLIENTE(
    cedula NUMBER(10) NOT NULL,
    nombre VARCHAR(10) NOT NULL,
    descuento NUMBER(2),
    direccion VARCHAR(12),
    telefono NUMBER(10) NOT NULL,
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
    formato VARCHAR(10) NOT NULL,
    rutaArchivos VARCHAR(5) NOT NULL,
    idAnuncioDigital NUMBER(10) NOT NULL
);

CREATE TABLE SEVENDEEN(
    idVentas NUMBER(5) NOT NULL,
    nombreEstilo VARCHAR(50) NOT NULL,
    nombreDesayuno VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

CREATE TABLE SEPIDEN(
    idPedidos NUMBER(5) NOT NULL,
    numeroFactura NUMBER(5) NOT NULL,
    nombreBas VARCHAR(50) NOT NULL,
    unidades NUMBER(3) NOT NULL
);

CREATE TABLE TELEFONO(
    cedula NUMBER(10) NOT NULL,
    telefonos NUMBER(10) NOT NULL
);

--  CICLO 1: XTablas --

DROP TABLE PRODUCTO;
DROP TABLE DESAYUNO;
DROP TABLE ESTILO;
DROP TABLE FACTURA;
DROP TABLE CAMPANA;
DROP TABLE ANUNCIO;
DROP TABLE BASICO;
DROP TABLE CLIENTE;
DROP TABLE FISICO;
DROP TABLE DIGITAL;
DROP TABLE SEVENDEEN;
DROP TABLE SEPIDEN;
DROP TABLE TELEFONO;

-- CRUD PRODUCTO --

INSERT INTO PRODUCTO (nombre, precio)
VALUES ('Yogur', 5000);
INSERT INTO PRODUCTO (nombre, precio)
VALUES ('Pan', 7000);
INSERT INTO PRODUCTO (nombre, precio)
VALUES ('Jugos', 8000);

INSERT INTO DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona)
VALUES ('Ingles', 571303,098662,'Bombas negras', 1);
INSERT INTO DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona)
VALUES ('Frances', 523857,274950,'Cartas', 2);
INSERT INTO DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona)
VALUES ('Champagne', 235667 , 21246, 'Cintas', 3);

INSERT INTO BASICO (nombre, descripccion)
VALUES ('frances','un cafe');
INSERT INTO BASICO (nombre, descripccion)
VALUES ('ingles','jugo');
INSERT INTO BASICO (nombre, descripccion)
VALUES ('Champagne','Milo');

INSERT INTO SEVENDEEN (idVentas,nombreEstilo,nombreDesayuno, precio)
VALUES (1256,'Normal','Ingles',20000)
INSERT INTO SEVENDEEN (idVentas,nombreEstilo,nombreDesayuno, precio)
VALUES (0863,'Normal','Frances',40000)
INSERT INTO SEVENDEEN (idVentas,nombreEstilo,nombreDesayuno, precio)
VALUES (2343,'Lujo','Champagne',50000)

-- CRUD ESTILO --

INSERT INTO ESTILO (nombre, numeroFactura, descripccion)
VALUES ('Normal', 1234, 'en bandejas, platos y pocillos de carton y servilletas de papel.');

INSERT INTO ESTILO (nombre,numeroFactura, descripccion)
VALUES ('Normal', 09876, 'bandejas de madera, platos, vasos y pocillos de ceramica, y servilletas de algodon.');

INSERT INTO ESTILO (nombre,numeroFactura, descripccion)
VALUES ('Lujo', 56382, 'en bandejas de plata, platos y pocillos de porcelana, vasos de cristal y servilletas de lino.');

-- CRUD FACTURA --

INSERT INTO FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (56382, 1234567891, 9876543219, 'Simple', TO_DATE('2025-03-10', 'YYYY-MM-DD'),'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 294302);
INSERT INTO FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (9876, 4791555677, 881932532, 'Lujo', TO_DATE('2025-05-19', 'YYYY-MM-DD'),'DOMICILIO', 1 , TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: amor mio, espero que este regalo te guste', 30000, 'P', 578912);
INSERT INTO FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta)
VALUES (1234, 479584289, 3578899, 'Simple', TO_DATE('2025-05-2', 'YYYY-MM-DD'),'DOMICILIO', 1 , TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), 'Motivo: aniversario, Texto: Madre hermosa, espero que este regalo te guste', 20000, 'P', 78572);

INSERT INTO SEPIDEN (idPedidos,numeroFactura, nombrebas, unidades)
VALUES (123, 56382,'ingles', 3);
INSERT INTO SEPIDEN (idPedidos,numeroFactura, nombrebas, unidades)
VALUES (345, 9876,'frances', 2);
INSERT INTO SEPIDEN (idPedidos,numeroFactura, nombrebas, unidades)
VALUES (765, 1234,'Champagne', 4);

-- CRUD CAMPANA --

INSERT INTO CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion)
VALUES (1, 'Yogur', 1001, 'Madrugando', 'Promocion de desayunos antes de las 6 am', 'Todos', 30000.00, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 3);

INSERT INTO CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion)
VALUES (2, 'Pan', 1002, 'Mananitas', 'Promocion de desayuno sencillo', 'Champagne, Ingles ', 20000.00, TO_DATE('2023-11-01', 'YYYY-MM-DD'), 6);

INSERT INTO CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion)
VALUES (3, 'Jugos', 1003, 'Deli Delicias', 'Promocion de desayuno normal', 'Frances', 15000.00, TO_DATE('2024-03-01', 'YYYY-MM-DD'), 4);

-- CRUD ANUNCIO --

INSERT INTO ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado)
VALUES (1001,'Madrugando', 'Madrugando' , TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F');
INSERT INTO ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado)
VALUES (1002,'Mananitas', 'Mananitas' , TO_DATE('2025-05-18', 'YYYY-MM-DD'), TO_DATE('2025-12-04', 'YYYY-MM-DD'), 1000000, 'F');
INSERT INTO ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado)
VALUES (1003,'Deli Delicias', 'Deli Delicias', TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F');

INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico)
VALUES ('C #12-5','4mX6m', 'lr104639');
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico)
VALUES ('C #20-3','20mX10m', 'lv12449');
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico)
VALUES ('C #39-1','40cmX35cm', 'lf081205');

INSERT INTO DIGITAL (uurl, especificacion,formato,rutaArchivos, idAnuncioDigital)
VALUES ('www.manana_madrugando1.com','Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos','Imagen','i.pdf', 081635);
INSERT INTO DIGITAL (uurl, especificacion,formato,rutaArchivos, idAnuncioDigital)
VALUES ('www.manana_madrugando2.com','Colores e imagenes llamativas','Imagen','I.jpg', 3455);
INSERT INTO DIGITAL (uurl, especificacion,formato,rutaArchivos, idAnuncioDigital)
VALUES ('www.manana_madrugando3.com','imagen interactivo','Imagen','N.pdf', 09875);

-- CRUD CLIENTE --

INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo)
VALUES (1053328359, 'Normal', 30,'Calle #12-5', 3222268079, 'mavelu04@gmail.com');
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo)
VALUES (1053312678, 'Sencillo', 10, 'Calle #43-2', 3222423349, 'hols04@gmail.com');
INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo)
VALUES (1087654324, 'Lujo', 15, 'Calle #68-2', 3227890036, 'basess04@gmail.com');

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

INSERT INTO PRODUCTO (nombre,precio) /*Se introduce un valor nulo en una columna que es no nula*/
VALUES ('Yogur', NULL);

INSERT INTO PRODUCTO (nombre, precio) /*El precio no debe tener valores negativos*/
VALUES ('Cafe', -9000)

-- CRUD DESAYUNO --
INSERT INTO DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) /*numeroBasico no puede tener enteros negativos*/
VALUES ('Ingles', 571303,-215125,'Bombas negras', 1);

INSERT INTO DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) /*Se insertan dos desayunos iguales*/
VALUES ('Frances', 571303, 1351351, 'Bombas blancas', 2);
INSERT INTO DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) 
VALUES ('Frances', 571303, 1351351, 'Bombas blancas', 2);

INSERT INTO DESAYUNO (nombre, numeroFacturaPersona, numeroBasico, decoracion, persona) /*Se excede la cantidad de enteros en persona*/
VALUES ('Frances', 571303, 1351351, 'Bombas azules', 5);

-- CRUD ESTILO --
INSERT INTO ESTILO (nombre, numeroFactura, descripccion) /*El numero de la factura solo deben ser enteros y no caracteres*/
VALUES ('Simple', 'numero100', 'en bandejas, platos y pocillos de carton y servilletas de papel.');

INSERT INTO ESTILO (nombre, numeroFactura, descripccion) /*El nombre del estilo solo debe ser Simple, Normal o Lujo*/
VALUES ('Nuevo', 408765432, 'en bandejas, platos y pocillos de carton y servilletas de papel.');

INSERT INTO ESTILO (nombre, numeroFactura, descripccion) /*La descripcion no puede ser nula*/
VALUES ('Lujo', 15234843, NULL);

-- CRUD FACTURA --
INSERT INTO FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) /*Se coloca un caracter en vez de un entero en unidades*/
VALUES (56382, 1234567891, 9876543219, 'Simple', TO_DATE('2025-03-10', 'YYYY-MM-DD'),'lujo completada', dos,TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 100000);

INSERT INTO FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) /*Se colocan enteros en nombreDesayuno*/
VALUES (56382, 1234567891, 9876543219, 61892, TO_DATE('2025-03-10', 'YYYY-MM-DD'),'lujo completada', 3,TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 100000);

INSERT INTO FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) /*Se exceden la cantidad de caracteres en estado*/
VALUES (56382, 1234567891, 9876543219, 61892, TO_DATE('2025-03-10', 'YYYY-MM-DD'),'lujo completada', 3,TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'Entregado', 100000);

-- CRUD CAMPANA --
INSERT INTO CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) /*Se excede la cantidad de caracteres en idProducto*/
VALUES (1, 'Chocolate', 1001, 'Madrugando', 'Promocion de desayunos antes de las 6 am', 'Todos', 30000.00, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 3);

INSERT INTO CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) /*Se insertan enteros en vez de caracteres en producto*/
VALUES (1, 'Yogur', 1001, 'Madrugando', 'Promocion de desayunos antes de las 6 am', 10102, 30000.00, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 3);

INSERT INTO CAMPANA (idCampana, idProducto, idAnuncio, nombre, descripccion, producto, presupuesto, fechaInicio, duracion) /*Cantidad de enteros exceddida en duracion*/
VALUES (3, 'Jugos', 1003, 'Deli Delicias', 'Promocion de desayuno normal', 'Frances', 15000.00, TO_DATE('2024-03-01', 'YYYY-MM-DD'), 40);

-- CRUD ANUNCIO --
INSERT INTO ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) /*Se insertan caracteres en vez de enteros en codigo*/
VALUES (mildos,'Mananitas', 'Mananitas' , TO_DATE('2025-05-18', 'YYYY-MM-DD'), TO_DATE('2025-12-04', 'YYYY-MM-DD'), 1000000, 'F');

INSERT INTO ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) /*Hay un valor nulo en una columna no nula*/
VALUES (1002,'Mananitas', 'Mananitas' , TO_DATE('2025-05-18', 'YYYY-MM-DD'), TO_DATE('2025-12-04', 'YYYY-MM-DD'), 1000000, NULL);

INSERT INTO ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado) /*Se insertan dos anuncios iguales*/
VALUES (1003,'Deli Delicias', 'Deli Delicias', TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F');
INSERT INTO ANUNCIO (codigo, campana, tituloCampana, fechaInicio, finAnuncio, costo, estado)
VALUES (1003,'Deli Delicias', 'Deli Delicias' , TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-10-01', 'YYYY-MM-DD'), 1000000, 'F');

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
VALUES ('diezmillonesnovecientostreinta', 'Normal', 30,'Calle #12-5', 3222268079, 'mavelu04@gmail.com');

-- CRUD FISICO --
INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico) /*Se insertan valores nulos en una columna no nula*/
VALUES ('C #20-3','20mX10m', NULL);

INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico) /*dimensionAnuncio no tiene el caracter 'X'*/
VALUES ('C #20-3','20m10m', 'lr104639');

INSERT INTO FISICO (direccion, dimensionAnuncio, idAnuncioFisico) /*Se insertan enteros en vez de caracteres*/
VALUES ('C #39-1','40cmX35cm', l081205);

-- CRUD DIGITAL --
INSERT INTO DIGITAL (uurl, especificacion,formato,rutaArchivos, idAnuncioDigital) /*la uurl no empieza con 'www.'*/
VALUES ('manana_madrugando2.com','Colores e imagenes llamativas','Imagen','I.jpg', 3455);

INSERT INTO DIGITAL (uurl, especificacion,formato,rutaArchivos, idAnuncioDigital) /*el formato esta escrito incorrectamente*/
VALUES ('www.manana_madrugando2.com','Colores e imagenes llamativas','I','I.jpg', 3455);

INSERT INTO DIGITAL (uurl, especificacion,formato,rutaArchivos, idAnuncioDigital) /*Se insertan enteros negativos en idAnuncioDigital*/
VALUES ('www.manana_madrugando1.com','Explosion de colores con imagenes de los desayunos ofrecidos y los descuentos','Imagen','i.py', 3589);

-- CRUD SEVENDEEN --
INSERT INTO SEVENDEEN (idVentas,nombreEstilo,nombreDesayuno, precio) /*El precio contiene enteros negativos*/
VALUES (1256,'Normal','Ingles', -20000)

INSERT INTO SEVENDEEN (idVentas,nombreEstilo,nombreDesayuno, precio) /*Se coloca NULL en una columna no nula*/
VALUES (1256,'Normal', NULL, 20000)

INSERT INTO SEVENDEEN (idVentas,nombreEstilo,nombreDesayuno, precio) /*nombreDesayuno ingresado de forma incorrecta*/
VALUES (2343,'Lujo','champagne',50000)

-- CRUD SEPIDEN --
INSERT INTO SEPIDEN (idPedidos,numeroFactura, nombrebas, unidades) /*El numero de la factura debe ser mayor a 0*/
VALUES (345, -9876,'frances', 2);

INSERT INTO SEPIDEN (idPedidos,numeroFactura, nombrebas, unidades) /*Se insertan dos sepiden iguales*/
VALUES (345, 9876,'ingles', 2);
INSERT INTO SEPIDEN (idPedidos,numeroFactura, nombrebas, unidades) 
VALUES (345, 9876,'ingles', 2);

INSERT INTO SEPIDEN (idPedidos,numeroFactura, nombrebas, unidades) /*Se insertan caracteres en vez de enteros en numeroFactura*/
VALUES (345, nuevemilochosientos,'frances', 2);

-- CRUD TELEFONO --
INSERT INTO TELEFONO(cedula, telefonos) /*Se exceden la cantidad de enteros*/
VALUES(1051357900325, 3133617294);

INSERT INTO TELEFONO(cedula, telefonos) /*Las columnas contienen enteros negativos*/
VALUES(-1051357900, -3133617294);

INSERT INTO TELEFONO(cedula, telefonos) /*Se inserta NULL en una columna no nula*/
VALUES(NULL, 3227644391);

-- CICLO 1: XPoblar --
INSERT INTO PRODUCTO (nombre, precio) /*El precio recibe valores negativos y no debe ser menor a cero*/
VALUES ('Fresa', -9000);

INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo) /*Recibe correos sin @*/
VALUES (1053328359, 'Normal', 30,'Calle #1-5', 3222268079, 'mavelu04gmail.com' );

INSERT INTO FACTURA (numero, numeroComprador, numeroDestinario, fecha, entrega, unidades, hora, detalle, total, estado, boleta) /*Recibe la cadena - en una columna que solo tiene enteros*/
VALUES (56382, 1234567891, 9876543219, TO_DATE('2025-03-10', 'YYYY-MM-DD'),'lujo completada', 2 ,TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000-5, 'E', 294302);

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

--CICLO 1: Atributos--
-- CRUD PRODUCTO --

ALTER TABLE PRODUCTO
ADD CONSTRAINT CK_PRODUCTO_precio CHECK (precio >= 0);

-- CRUD DESAYUNO--

ALTER TABLE DESAYUNO
ADD CONSTRAINT CK_DESAYUNO_numeroFacturaPersona CHECK (numeroFacturaPersona > 0);

ALTER TABLE DESAYUNO
ADD CONSTRAINT CK_DESAYUNO_numeroBasico CHECK (numeroBasico > 0);

-- CRUD ESTILO --

ALTER TABLE ESTILO
ADD CONSTRAINT CK_ESTILO_nombre CHECK (nombre IN ('Simple', 'Normal', 'Lujo'));
ALTER TABLE ESTILO
ADD CONSTRAINT CK_ESTILO_numeroFactura CHECK (numeroFactura > 0 );


--CRUD FACTURA--
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_numero CHECK (numero >= 0);
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_numeroComprador CHECK (numeroComprador >= 0);
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_numeroDestinario CHECK (numeroDestinario >= 0);
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_entrega CHECK (entrega = UPPER(entrega) AND entrega IN ('DOMICILIO','RECOGER'));
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_unidades CHECK (unidades > 0);
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_estado CHECK (estado IN ('P','C','F','E'));
ALTER TABLE FACTURA
ADD CONSTRAINT CK_FACTURA_total CHECK ( MOD(total,100)=0 );

--CRUD CAMPANA--
ALTER TABLE CAMPANA
ADD CONSTRAINT CK_CAMPANA_presupuesto CHECK ( MOD(presupuesto,100)=0 );

--CRUD ANUNCIO--
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_ANUNCIO_codigo CHECK (codigo >= 0);
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_ANUNCIO_tituloCampana CHECK (tituloCampana = UPPER(tituloCampana));
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_ANUNCIO_costo CHECK ( MOD(costo,100)= 0);
ALTER TABLE ANUNCIO
ADD CONSTRAINT CK_ANUNCIO_estado CHECK (estado IN ('P','C','F','E'));

-- CRUD BASICO--

ALTER TABLE BASICO
ADD CONSTRAINT CK_BASICO_nombre CHECK (nombre = UPPER(nombre));

--CRUD CLIENTE--

ALTER TABLE CLIENTE
ADD CONSTRAINT CK_CLIENTE_cedula CHECK (cedula >= 0);
ALTER TABLE CLIENTE
ADD CONSTRAINT CK_CLIENTE_descuento CHECK (descuento >= 0 AND descuento <= 100);
ALTER TABLE CLIENTE
ADD CONSTRAINT CK_CLIENTE_telefono CHECK (telefono > 0 );
ALTER TABLE CLIENTE
ADD CONSTRAINT CK_CLIENTE_correo CHECK (correo LIKE '%@%');

-- CRUD FISICO--

ALTER TABLE FISICO
ADD CONSTRAINT CK_FISICO_dimensionAnuncio CHECK (dimensionAnuncio LIKE '%X%');

-- CRUD DIGITAL--

ALTER TABLE DIGITAL
ADD CONSTRAINT CK_DIGITAL_UURL CHECK (UURL LIKE 'www.%');
ALTER TABLE DIGITAL
ADD CONSTRAINT CK_DIGITAL_formato CHECK (formato IN ('Imagen', 'Texto', 'Video', 'Audio'));
ALTER TABLE DIGITAL
ADD CONSTRAINT CK_DIGITAL_rutaArchivos CHECK (rutaArchivos LIKE '%.pdf' OR rutaArchivos LIKE '%.jpg' OR rutaArchivos LIKE '%.JPEG' OR rutaArchivos LIKE '%.GIF');

-- CRUD SEVENDEEN --

ALTER TABLE SEVENDEEN
ADD CONSTRAINT CK_SEVENDEEN_nombreEstilo CHECK (nombreEstilo = UPPER(nombreEstilo));
ALTER TABLE SEVENDEEN
ADD CONSTRAINT CK_SEVENDEEN_nombreDesayuno CHECK (nombreDesayuno = UPPER(nombreDesayuno));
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
ADD CONSTRAINT PK_PRODUCTO_nombre PRIMARY KEY (nombre);

-- CRUD DESAYUNO --
ALTER TABLE DESAYUNO
ADD CONSTRAINT PK_DESAYUNO_nombre PRIMARY KEY (nombre);

-- CRUD ESTILO --
ALTER TABLE ESTILO
ADD CONSTRAINT PK_ESTILO PRIMARY KEY (nombre);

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
ADD CONSTRAINT PK_DIGITAL PRIMARY KEY (idAnuncioDigital);

-- CRUD TELEFONO --
ALTER TABLE TELEFONO
ADD CONSTRAINT PK_TELEFONO PRIMARY KEY (cedula);

-- CRUD SEPIDEN --
ALTER TABLE SEPIDEN
ADD CONSTRAINT PK_SEPIDEN PRIMARY KEY (idPedidos);

-- CRUD SEVENDEEN--
ALTER TABLE SEVENDEEN
ADD CONSTRAINT PK_SEVENDEEN PRIMARY KEY (idVentas);

--CICLO 1: Únicas--

-- CRUD DESAYUNO --
ALTER TABLE DESAYUNO
ADD CONSTRAINT UK_DESAYUNO_numeroBasico UNIQUE (numeroBasico);

-- CRUD FACTURA --
ALTER TABLE FACTURA
ADD CONSTRAINT UK_FACTURA_boleta UNIQUE (boleta);

-- CRUD CAMPANA --
ALTER TABLE CAMPANA
ADD CONSTRAINT UK_CAMPANA_nombre UNIQUE (nombre);

-- CICLO 1: Foráneas --

ALTER TABLE ESTILO 
ADD CONSTRAINT FK_ESTILO_FACTURA
FOREIGN KEY (numeroFactura) REFERENCES FACTURA(numero);

ALTER TABLE FACTURA
ADD CONSTRAINT FK_FACTURA_CLIENTE
FOREIGN KEY (numeroComprador) REFERENCES CLIENTE(cedula);

ALTER TABLE FACTURA
ADD CONSTRAINT FK_FACTURA_CLIENTE
FOREIGN KEY (numeroDestinario) REFERENCES CLIENTE(cedula); 

ALTER TABLE CAMPANA
ADD CONSTRAINT FK_CAMPANA_PRODUCTO
FOREIGN KEY (idProducto) REFERENCES PRODUCTO(nombre);

ALTER TABLE CAMPANA
ADD CONSTRAINT FK_CAMPANA_ANUNCIO
FOREIGN KEY (idAnuncio) REFERENCES ANUNCIO(codigo);

ALTER TABLE SEVENDEEN
ADD CONSTRAINT FK_SEVENDEEN_DESAYUNO
FOREIGN KEY (nombreDesayuno) REFERENCES DESAYUNO(nombre);

ALTER TABLE SEVENDEEN
ADD CONSTRAINT FK_SEVENDEEN_ESTILO
FOREIGN KEY (nombreEstilo) REFERENCES ESTILO(nombre);

ALTER TABLE SEPIDEN
ADD CONSTRAINT FK_SEPIDEN_FACTURA
FOREIGN KEY (numeroFactura) REFERENCES FACTURA(numero);

ALTER TABLE SEPIDEN
ADD CONSTRAINT FK_SEPIDEN_BASICO
FOREIGN KEY (nombrebas) REFERENCES BASICO(nombre);

--borrar--
ALTER TABLE SEPIDEN
DROP CONSTRAINT FK_SEPIDEN_BASICO;

ALTER TABLE CAMPANA
DROP CONSTRAINT FK_CAMPANA_PRODUCTO;

ALTER TABLE FACTURA
DROP CONSTRAINT FK_FACTURA_CLIENTE;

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

INSERT INTO FACTURA (numero, numeroComprador, numeroDestinario, fecha, entrega, unidades, hora, detalle, total, estado, boleta) 
VALUES (56382, 1234567891, 9876543219, TO_DATE('2025-03-10', 'YYYY-MM-DD'),'DOMICILIO', 'dos' ,TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 70000, 'E', 294302);


--D. Construcción: protegiendo 3--

/*Deseamos validar que el nombre recibe otros estilos
Esta protegida por la restriccion CK_ESTILO_NOMBRE */

INSERT INTO ESTILO (nombre, numeroFactura, descripccion)
VALUES ('Simple', 10485438, 'Al gusto del consumidor'); 

/*Deseamos validar que la urr funciona, el tipo de ruta de archivo y el formato
Esta protegida por la restriccion CK_DIGITAL_rutaArchivos,CK_DIGITAL_formato,CK_DIGITAL_UURL */

INSERT INTO DIGITAL (uurl, especificacion, formato,rutaArchivos, idAnuncioDigital)
VALUES('www.DesayunosDel.com', 'muchos alimentos y colores', 'Video', 'd.pdf', 12345 )

/* Deseamos validar el porcentaje de descuento
Esta protegida por la restriccion de CK_CLIENTE_descuento*/

INSERT INTO CLIENTE (cedula, nombre, descuento, direccion, telefono, correo)
VALUES (1053467789, 'Normal', 1000 ,'Carrera #127-5', 3220993807, 'lulo04@gmail.com' );


--E. Construccion : consultando--

--CICLO 1: <el estilo con mas compras>

SELECT nombreDesayuno, SUM(unidades) AS total_unidades_vendidas
FROM FACTURA
GROUP BY nombreDesayuno
ORDER BY total_unidades_vendidas DESC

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
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (21376, 35189675, 10616486, 'Simple', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 15367, 'E', 63307);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (13047, 764176056, 465449608, 'Simple' TO_DATE('2025-03-10', 'YYYY-MM-DD'), 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 42730, 'E', 22920);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (31374, 992969645, 370772397, 'Simple', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 1, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 30913, 'E', 46367);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (25800, 122149965, 650165227, 'Simple', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 29246, 'E', 7333);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (30588, 132640169, 749069142, 'Simple', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 1, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: cumpleanos, Texto: querida hermana, feliz cumpleanos', 48310, 'E', 75871);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (20962, 355499551, 76820202, 'Lujo', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 43692, 'P', 62673);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (25962, 599083723, 431626357, 'Lujo', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 26941, 'P', 18221);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (53571, 261742713, 139420408, 'Lujo', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 66564, 'P', 48640);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (48391, 965976316, 159759725, 'Lujo', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 2, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 62511, 'P', 79460);
insert into FACTURA (numero, numeroComprador, numeroDestinario, nombreDesayuno, fecha, entrega, unidades, hora, detalle, total, estado, boleta) values (56821, 784993856, 558518343, 'Lujo', TO_DATE('2025-03-10', 'YYYY-MM-DD'), 'DOMICILIO', 1, TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), 'Motivo: graduacion, Texto: muchas gracias compañero', 43463, 'P', 60679);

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





