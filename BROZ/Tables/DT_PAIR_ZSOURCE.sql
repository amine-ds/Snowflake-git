/*
    Objet        : Table DT_PAIR_ZSOURCE
    Auteur       : CI/CD test
    Date         : 2026-12-06
    Description  : Table source du test TEST-006 (2 fichiers dependants).
                   Nommee "Z..." volontairement : l'ordre alphabetique des
                   fichiers (DT_PAIR_AFINAL < DT_PAIR_ZSOURCE) est inverse de
                   l'ordre de deploiement reel attendu, pour re-verifier que
                   la detection de dependances l'emporte sur l'alphabet.
*/
DECLARE
    vEnv varchar := 'QUA';
    vSchema varchar := 'BROZ';
    vTable varchar := 'DT_PAIR_ZSOURCE';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    CREATE TABLE IF NOT EXISTS IDENTIFIER(:vTableComplet)
    (
        ID NUMBER COMMENT 'Identifiant technique',
        LB_LIBELLE VARCHAR COMMENT 'Libelle de test',
        DT_CREATION TIMESTAMP_NTZ COMMENT 'Date de creation de la ligne'
    )
    COMMENT = 'Table source du test de dependance TEST-006';

    INSERT INTO IDENTIFIER(:vTableComplet) (ID, LB_LIBELLE, DT_CREATION)
    SELECT SEQ4(), 'Ligne ' || SEQ4()::VARCHAR, CURRENT_TIMESTAMP()
    FROM TABLE(GENERATOR(ROWCOUNT => 5));

    RETURN 'Table ' || :vTableComplet || ' creee avec succes';
END;
--
