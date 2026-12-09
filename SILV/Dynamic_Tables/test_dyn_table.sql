/*
    Objet        : Table dynamique TEST_PIPELINE_DYN
    Auteur       : CI/CD test
    Date         : 2026-11-257
    Description  : Table dynamique de test, pour valider le deploiement et
                   l'ajout en memoire du prefixe NP_ au warehouse pour QUA.
*/
DECLARE
    --Déclaration de l'environnement, seule variable à modifier pour la livraison
    vEnv varchar := 'QUA';
    --Une seule base par environnement ; la zone est un schéma à l'intérieur
    vSchema varchar := 'SILV';
    vTable varchar := 'TEST_PIPELINE_DYN';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
    vSource varchar := :vEnv || '.BROZ.TEST_PIPELINE';
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    -- WAREHOUSE en dur : toujours le nom de PROD dans le fichier, le
    -- deploiement ajoute le prefixe NP_ en memoire pour QUA (jamais sur disque).
    CREATE OR REPLACE DYNAMIC TABLE IDENTIFIER(:vTableComplet)
    (
        ID NUMBER COMMENT 'Identifiant technique',
        LB_LIBELLE VARCHAR COMMENT 'Libellé de test',
        DT_CREATION TIMESTAMP_NTZ COMMENT 'Date de création de la ligne'
    )
    TARGET_LAG = DOWNSTREAM
    WAREHOUSE = NP_COMPUTE_WH
    REFRESH_MODE = INCREMENTAL
    INITIALIZE = ON_CREATE
    COMMENT = 'Table dynamique de test pour la pipeline CI/CD'
    AS
    SELECT
        ID,
        LB_LIBELLE,
        DT_CREATION
    FROM IDENTIFIER(:vSource);

    RETURN 'Table dynamique ' || :vTableComplet || ' créée avec succès';
END;
