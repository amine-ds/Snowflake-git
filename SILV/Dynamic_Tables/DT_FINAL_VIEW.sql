/*
    Objet        : Table dynamique DT_FINAL_VIEW
    Auteur       : CI/CD test
    Date         : 2026-12-067
    Description  : Depend de BROZ.DT_FINAL_ROOT (TEST-008).
*/
DECLARE
    vEnv varchar := 'QUA';
    vSchema varchar := 'SILV';
    vTable varchar := 'DT_FINAL_VIEW';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
    vSource varchar := :vEnv || '.BROZ.DT_FINAL_ROOT';
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    CREATE OR REPLACE DYNAMIC TABLE IDENTIFIER(:vTableComplet)
    (
        ID NUMBER COMMENT 'Identifiant technique',
        LB_LIBELLE VARCHAR COMMENT 'Libelle de test',
        DT_CREATION TIMESTAMP_NTZ COMMENT 'Date de creation de la ligne'
    )
    TARGET_LAG = DOWNSTREAM
    WAREHOUSE = NP_COMPUTE_WH
    REFRESH_MODE = INCREMENTAL
    INITIALIZE = ON_CREATE
    COMMENT = 'Maillon 2/2 du test de dependance TEST-008'
    AS
    SELECT
        ID,
        LB_LIBELLE,
        DT_CREATION
    FROM IDENTIFIER(:vSource);

    RETURN 'Table dynamique ' || :vTableComplet || ' creee avec succes';
END;
