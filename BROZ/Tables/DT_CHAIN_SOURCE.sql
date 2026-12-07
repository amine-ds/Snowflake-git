/*
    Objet        : Table DT_CHAIN_SOURCE
    Auteur       : CI/CD test
    Date         : 2026-12-06
    Description  : Table source du test de chaine de dependances (TEST-005).
                   Auto-suffisante (ne lit aucune autre table) pour que le
                   test de deploiement reel ne depende d'aucun prealable.
*/
DECLARE
    vEnv varchar := 'PRD';
    vSchema varchar := 'BROZ';
    vTable varchar := 'DT_CHAIN_SOURCE';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    CREATE TABLE IF NOT EXISTS IDENTIFIER(:vTableComplet)
    (
        ID NUMBER COMMENT 'Identifiant technique',
        LB_LIBELLE VARCHAR COMMENT 'Libelle de test',
        DT_CREATION TIMESTAMP_NTZ COMMENT 'Date de creation de la ligne'
    )
    COMMENT = 'Table source du test de chaine de dependances TEST-005';

    INSERT INTO IDENTIFIER(:vTableComplet) (ID, LB_LIBELLE, DT_CREATION)
    SELECT SEQ4(), 'Ligne ' || SEQ4()::VARCHAR, CURRENT_TIMESTAMP()
    FROM TABLE(GENERATOR(ROWCOUNT => 5));

    RETURN 'Table ' || :vTableComplet || ' creee avec succes';
END;--
