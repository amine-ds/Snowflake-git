/*
    Objet        : Fonction FN_TEST_SQUARE
    Auteur       : CI/CD test
    Date         : 2026-12-07
    Description  : Fonction de test (TEST-0xx), destinee a valider que les
                   objets FUNCTION sont desormais reconnus par
                   ordering.py (CREATE_OBJECT_PATTERN etendu).
*/
DECLARE
    vEnv varchar := 'QUA';
    vSchema varchar := 'SILV';
    vFunction varchar := 'FN_TEST_SQUARE';
    vFunctionComplet varchar := :vEnv || '.' || :vSchema || '.' || :vFunction;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    CREATE OR REPLACE FUNCTION IDENTIFIER(:vFunctionComplet) (P_VALUE NUMBER)
    RETURNS NUMBER
    LANGUAGE SQL
    COMMENT = 'Fonction de test (TEST-0xx) : retourne le carre de P_VALUE'
    AS
    $$
        P_VALUE * P_VALUE
    $$;

    RETURN 'Fonction ' || :vFunctionComplet || ' creee avec succes';
END;
