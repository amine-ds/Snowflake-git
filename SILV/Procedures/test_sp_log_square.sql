/*
    Objet        : Procedure stockee SP_TEST_LOG_SQUARE
    Auteur       : CI/CD test
    Date         : 2026-12-07
    Description  : Procedure de test (TEST-0xx) qui appelle FN_TEST_SQUARE
                   (meme PR, voir SILV/Function/test_fn_square.sql) pour
                   valider que la dependance FUNCTION -> PROCEDURE est bien
                   detectee automatiquement par ordering.py.
*/
DECLARE
    vEnv varchar := 'QUA';
    vSchema varchar := 'SILV';
    vProcedure varchar := 'SP_TEST_LOG_SQUARE';
    vProcedureComplet varchar := :vEnv || '.' || :vSchema || '.' || :vProcedure;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    CREATE OR REPLACE PROCEDURE IDENTIFIER(:vProcedureComplet) (P_VALUE NUMBER)
    RETURNS VARCHAR
    LANGUAGE SQL
    COMMENT = 'Procedure de test (TEST-0xx) : logge le carre de P_VALUE via FN_TEST_SQUARE'
    AS
    $$
    DECLARE
        v_result NUMBER;
    BEGIN
        v_result := (SELECT FN_TEST_SQUARE(:P_VALUE));
        RETURN 'Carre calcule : ' || v_result;
    END;
    $$;

    RETURN 'Procedure ' || :vProcedureComplet || ' creee avec succes';
END;
