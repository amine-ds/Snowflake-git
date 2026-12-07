/*
    Objet        : Table DT_RETEST_SOURCE
    Auteur       : CI/CD test
    Date         : 2026-12-06
    Description  : Table source du test TEST-007 (retest apres le fix
                   list_changed_sql.py : verifie que la PR ne touche bien
                   que les fichiers reellement nouveaux de ce ticket, sans
                   redeployer par erreur des fichiers herites de PRD).
*/
DECLARE
    vEnv varchar := 'PRD';
    vSchema varchar := 'BROZ';
    vTable varchar := 'DT_RETEST_SOURCE';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    CREATE TABLE IF NOT EXISTS IDENTIFIER(:vTableComplet)
    (
        ID NUMBER COMMENT 'Identifiant technique',
        LB_LIBELLE VARCHAR COMMENT 'Libelle de test',
        DT_CREATION TIMESTAMP_NTZ COMMENT 'Date de creation de la ligne'
    )
    COMMENT = 'Table source du test de dependance TEST-007';

    INSERT INTO IDENTIFIER(:vTableComplet) (ID, LB_LIBELLE, DT_CREATION)
    SELECT SEQ4(), 'Ligne ' || SEQ4()::VARCHAR, CURRENT_TIMESTAMP()
    FROM TABLE(GENERATOR(ROWCOUNT => 5));

    RETURN 'Table ' || :vTableComplet || ' creee avec succes';
END;--
