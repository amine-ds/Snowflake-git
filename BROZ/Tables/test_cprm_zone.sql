/*
    Objet        : Table TEST_CPRM_ZONE
    Auteur       : CI/CD test
    Date         : 2026-12-03
    Description  : Table de test pour valider la structure reelle BROZ/SILV/Gold.
*/
DECLARE
    vEnv varchar := 'PRD';
    vSchema varchar := 'BROZ';
    vTable varchar := 'TEST_CPRM_ZONE';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);
    CREATE TABLE IF NOT EXISTS IDENTIFIER(:vTableComplet) (ID NUMBER, LB_LIBELLE VARCHAR);
    RETURN 'Table ' || :vTableComplet || ' créée avec succès';
END;
--
