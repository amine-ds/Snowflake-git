/*
    Objet        : Table TEST_DEPLOY_ARTIFACT
    Auteur       : CI/CD test
    Date         : 2026-12-07
    Description  : Table de test pour TEST-009, destinee a valider que le
                   fichier de deploiement regroupe (deployment_artifact/
                   deployment_<ENV>.sql + manifest.md) est bien genere et
                   publie en .zip sur la pull request, avant et apres
                   l'execution du deploiement.
*/
DECLARE
    --Déclaration de l'environnement, seule variable à modifier pour la livraison
    vEnv varchar := 'QUA';
    --Une seule base par environnement ; la zone est un schéma à l'intérieur
    vSchema varchar := 'BROZ';
    vTable varchar := 'TEST_DEPLOY_ARTIFACT';
    vTableComplet varchar := :vEnv || '.' || :vSchema || '.' || :vTable;
BEGIN
    USE DATABASE IDENTIFIER(:vEnv);

    CREATE TABLE IF NOT EXISTS IDENTIFIER(:vTableComplet)
    (
        ID NUMBER COMMENT 'Identifiant technique',
        LB_LIBELLE VARCHAR COMMENT 'Libellé de test',
        DT_CREATION TIMESTAMP_NTZ COMMENT 'Date de création de la ligne'
    )
    COMMENT = 'Table créée pour valider la publication du fichier de déploiement regroupé (TEST-009)';

    RETURN 'Table ' || :vTableComplet || ' créée avec succès';
END;--
