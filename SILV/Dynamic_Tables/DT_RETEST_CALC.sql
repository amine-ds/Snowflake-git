/*
    Objet        : Table dynamique DT_RETEST_CALC
    Auteur       : CI/CD test
    Date         : 2026-12-067
    Description  : Depend de BROZ.DT_RETEST_SOURCE (TEST-007).
*/
DECLARE
    vEnv varchar := 'QUA';
    vSchema varchar := 'SILV';
    vTable varchar := 'DT_RETEST_CALC';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
    vSource varchar := :vEnv || '.BROZ.DT_RETEST_SOURCE';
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
    COMMENT = 'Maillon 2/2 du test de dependance TEST-007'
    AS
    SELECT
        ID,
        LB_LIBELLE,
        DT_CREATION
    FROM IDENTIFIER(:vSource);

    RETURN 'Table dynamique ' || :vTableComplet || ' creee avec succes';
END;
