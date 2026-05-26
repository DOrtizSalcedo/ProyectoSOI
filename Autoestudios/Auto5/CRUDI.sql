-- CRUDI --
CREATE OR REPLACE PACKAGE BODY PC_PMODELS AS

    FUNCTION add(namee VARCHAR2, catalogDescription VARCHAR2) RETURN NUMBER IS
        new_id NUMBER;
    BEGIN
        SELECT NVL(MAX(ProductModelID), 0) + 1 INTO new_id FROM ProductModel;
        INSERT INTO ProductModel (ProductModelID, Namee, CatalogDescription)
        VALUES (new_id, namee, catalogDescription);

        RETURN new_id;
    END;

    PROCEDURE addDescription(p_ProductModelID NUMBER, p_Culture VARCHAR2, p_Description VARCHAR2) IS
        new_desc_id NUMBER;
        new_link_id VARCHAR2(20);
    BEGIN
        SELECT NVL(MAX(ProductDescriptionID), 0) + 1 INTO new_desc_id FROM ProductDescription;

        INSERT INTO ProductDescription (ProductDescriptionID, Descriptioon)
        VALUES (new_desc_id, p_Description);
        new_link_id := TO_CHAR(p_ProductModelID) || '_' || p_Culture;

        INSERT INTO ProductModelProductDescription (
            IdProductModelProductDescription, Culture, ProductModelID, ProductDescriptionID
        ) VALUES (
            new_link_id, p_Culture, p_ProductModelID, new_desc_id
        );
    END;

    PROCEDURE delDescription(p_ProductModelID NUMBER, p_Culture VARCHAR2) IS
    BEGIN
        DELETE FROM ProductModelProductDescription
        WHERE ProductModelID = p_ProductModelID AND Culture = p_Culture;
    END;

    FUNCTION consult(p_ProductModelID NUMBER) RETURN SYS_REFCURSOR IS
        cur SYS_REFCURSOR;
    BEGIN
        OPEN cur FOR
            SELECT * FROM ProductModel
            WHERE ProductModelID = p_ProductModelID;
        RETURN cur;
    END;

    PROCEDURE delete(p_ProductModelID NUMBER) IS
    BEGIN
        DELETE FROM ProductModelProductDescription WHERE ProductModelID = p_ProductModelID;
        DELETE FROM ProductModel WHERE ProductModelID = p_ProductModelID;
    END;

    FUNCTION coDescription(p_ProductModelID NUMBER, p_Culture VARCHAR2) RETURN VARCHAR2 IS
        desc_text VARCHAR2(555);
    BEGIN
        SELECT pd.Descriptioon INTO desc_text
        FROM ProductDescription pd
        JOIN ProductModelProductDescription mpd
        ON pd.ProductDescriptionID = mpd.ProductDescriptionID
        WHERE mpd.ProductModelID = p_ProductModelID AND mpd.Culture = p_Culture;

        RETURN desc_text;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;

    FUNCTION coPModels(p_Culture VARCHAR2) RETURN SYS_REFCURSOR IS
        cur SYS_REFCURSOR;
    BEGIN
        OPEN cur FOR
            SELECT pm.ProductModelID, pm.Namee, pd.Descriptioon
            FROM ProductModel pm
            JOIN ProductModelProductDescription mpd
              ON pm.ProductModelID = mpd.ProductModelID
            JOIN ProductDescription pd
              ON mpd.ProductDescriptionID = pd.ProductDescriptionID
            WHERE mpd.Culture = p_Culture;
        RETURN cur;
    END;

END PC_PMODELS;
