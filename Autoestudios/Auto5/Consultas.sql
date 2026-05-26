-- Consultas --
-- Galeria --
SELECT *
FROM GALERIA
WHERE idGalery = 1;

-- Productos mas vendidos --
SELECT PM.Namee, MVS.yearr
FROM ProductModel AS PM
JOIN MASVENDIDOS AS MVS ON PM.ProductModelID = MVS.ProductModelID;

-- Porcentaje de comentarios negativos --
SELECT 
    (COUNT(DISTINCT C.ProductModelID) * 100.0 / (SELECT COUNT(*) FROM ProductModel)) AS Negative_percent
FROM COMENTARIO AS C
GROUP BY C.ProductModelID
HAVING SUM(CASE WHEN Negative = 0 THEN 1 ELSE 0 END) = 0;

-- Generar modelos y comentarios --
SELECT dbms_xmlgen.getxmltype(
    'SELECT PM.name, COM.texto 
     FROM ProductModel AS PM 
     JOIN COMENTARIO AS COM ON PM.ProductModelID = COM.ProductModelID'
) AS xml_output
FROM dual;

-- Consultar datos --
DECLARE
  v_xml XMLTYPE := XMLTYPE(
    '<Modelos>
       <Modelo>
         <Namee>Modelo A</Namee>
         <yearr>2022</yearr>
       </Modelo>
       <Modelo>
         <Namee>Modelo B</Namee>
         <yearr>2023</yearr>
       </Modelo>
     </Modelos>'
  );
BEGIN
  FOR da IN (
    SELECT *
    FROM XMLTable('/Modelos/Modelo'
           PASSING v_xml
           COLUMNS
             namee VARCHAR2(50) PATH 'Namee',
             yearr   NUMBER     PATH 'year')
  ) LOOP
    DBMS_OUTPUT.PUT_LINE(da.nombre || ' - ' || da.anio);
  END LOOP;
END;


