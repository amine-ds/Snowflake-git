/*
    Objet        : Task TASK_TEST_LOG_SQUARE
    Auteur       : CI/CD test
    Date         : 2026-12-07
    Description  : Task de test (TEST-0xx) qui appelle SP_TEST_LOG_SQUARE
                   (meme PR, voir SILV/Procedures/test_sp_log_square.sql).
                   Valide que : (1) TASK est reconnu comme objet cree,
                   (2) la dependance vers la procedure est detectee
                   automatiquement, (3) la task est bien deployee en
                   dernier (regle de departage de ordering.py).

                   Volontairement PAS demarree : une task Snowflake est
                   creee SUSPENDED par defaut, et seul un ALTER TASK ...
                   RESUME explicite (absent ici) l'activerait.
*/
DECLARE
    vEnv varchar := 'QUA';
    vSchema varchar := 'SILV';
    vTask varchar := 'TASK_TEST_LOG_SQUARE';
    vTaskComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTask;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    CREATE OR REPLACE TASK IDENTIFIER(:vTaskComplet)
    WAREHOUSE = NP_COMPUTE_WH
    SCHEDULE = 'USING CRON 0 6 * * * UTC'
    COMMENT = 'Task de test (TEST-0xx), creee SUSPENDED : appelle SP_TEST_LOG_SQUARE'
    AS
        CALL SP_TEST_LOG_SQUARE(2);

    RETURN 'Task ' || :vTaskComplet || ' creee avec succes (SUSPENDED, non demarree)';
END;
