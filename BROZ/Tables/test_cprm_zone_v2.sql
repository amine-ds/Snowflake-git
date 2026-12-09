/*
    Objet        : Table TEST_CPRM_ZONE_V2
    Auteur       : CI/CD test
    Date         : 2026-12-03
    Description  : Nouveau fichier de test (TEST-004), apres suppression
                   des anciennes branches de ticket.
*/
DECLARE
    vEnv varchar := 'QUA';
    vSchema varchar := 'BROZ';
    vTable varchar := 'TEST_CPRM_ZONE_V2';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);
    CREATE TABLE IF NOT EXISTS IDENTIFIER(:vTableComplet) (ID NUMBER, LB_LIBELLE VARCHAR);
    RETURN 'Table ' || :vTableComplet || ' créée avec succès';
END;
--
