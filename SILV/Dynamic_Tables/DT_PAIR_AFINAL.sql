/*
    Objet        : Table dynamique DT_PAIR_AFINAL
    Auteur       : CI/CD test
    Date         : 2026-12-067
    Description  : Depend de BROZ.DT_PAIR_ZSOURCE (TEST-006). Nommee "A..."
                   volontairement pour que l'ordre alphabetique (A < Z) soit
                   l'inverse de l'ordre de deploiement attendu : ce fichier
                   doit etre deploye APRES DT_PAIR_ZSOURCE malgre ca.
*/
DECLARE
    vEnv varchar := 'QUA';
    vSchema varchar := 'SILV';
    vTable varchar := 'DT_PAIR_AFINAL';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
    vSource varchar := :vEnv || '.BROZ.DT_PAIR_ZSOURCE';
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
    COMMENT = 'Maillon 2/2 du test de dependance TEST-006'
    AS
    SELECT
        ID,
        LB_LIBELLE,
        DT_CREATION
    FROM IDENTIFIER(:vSource);

    RETURN 'Table dynamique ' || :vTableComplet || ' creee avec succes';
END;
