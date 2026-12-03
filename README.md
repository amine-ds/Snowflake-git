# snowflake-git — scripts SQL Snowflake

Ce dépôt contient uniquement le code SQL à déployer sur Snowflake et les 3
branches longues `DEV`/`QUAL`/`PRD`. La logique de lint et de déploiement
(scripts Python, étapes du workflow), **ainsi que** les Environments GitHub
`qual`/`prod` et leurs secrets Snowflake, vivent dans un dépôt séparé et
mutualisé :
**[amine-ds/snowflake-admin](https://github.com/amine-ds/snowflake-admin)**
— voir son README pour le détail du mécanisme (reusable workflow) et la
mise en place des comptes de service/secrets. Ce dépôt ne contient donc
lui-même aucun secret.

## 1. Modèle de branches

```
PRD ──(create branch TICKET-123)──> TICKET-123
                                        │
                                        ▼  merge, aucune pipeline
                                       DEV
                                        │
                                        ▼  PR vers QUAL : lint + déploiement
                                        │  automatique sur QUA
                                       QUAL
                                        │
                                        ▼  PR vers PRD : lint + déploiement
                                            sur PRD, validation manuelle requise
                                       PRD
```

- Une branche de ticket est créée **depuis `PRD`**, généralement nommée
  d'après le numéro de ticket.
- Merge dans `DEV` : **aucune pipeline ne se déclenche** (vous avez déjà
  testé manuellement sur votre environnement DEV avant ce merge).
- PR vers `QUAL` : lint + déploiement automatique sur `QUA`, sans
  validation manuelle.
- PR vers `PRD` : lint + déploiement sur `PRD`, avec validation manuelle
  obligatoire d'un admin Snowflake.

Comme auparavant, le déploiement a lieu **avant** le merge (sur la PR
elle-même) : attendez que la PR passe au vert avant de la merger.

**Après un déploiement réussi**, le workflow committe automatiquement sur
la branche de la PR la valeur réellement déployée (`vEnv`, warehouse) dans
le(s) fichier(s) concerné(s) — sinon le fichier garderait pour toujours ce
que vous avez écrit (ex. `vEnv='DEV'`), même après un déploiement prod
réussi. Un nouveau `git pull` sur votre branche de ticket après un run vert
vous montrera donc l'état réellement déployé.

## 2. Arborescence attendue

```
BROZ/                        zone bronze
  Tables/, Stage/, Tasks/, Streams/, File_Format/, Storage_Integrations/...
BROZ_RESTRICTED/              zone bronze restreinte (même rang que BROZ)
SILV/                        zone silver
  Tables/, Dynamic_Tables/, Views/, Function/, Procedures/, Stage/, Tasks/, Streams/...
Gold/                        zone gold
  Tables/, Dynamic_Tables/, Stage/, Tasks/, Streams/, Storage_Integrations/...
pipeline-zones.json           déclare les zones ci-dessus et leur ordre de déploiement
.github/workflows/snowflake-cicd.yml   workflow appelant (invoque snowflake-admin)
```

Chaque zone (`BROZ`, `SILV`, `Gold`) est à la racine du dépôt — pas sous un
dossier `sql/` — avec un sous-dossier par type d'objet (ignoré par le calcul
de zone/ordre). `pipeline-zones.json` déclare ces noms de zone et leur
rang de déploiement ; sans lui, `snowflake-admin` utiliserait sa convention
par défaut (`sql/brz|slv|gld/`), qui ne correspond pas à notre organisation.

Chaque fichier `.sql` est un bloc anonyme Snowflake Scripting
(`DECLARE ... BEGIN ... END;`), déployé d'un bloc.

## 3. Conventions attendues par le lint

- Pas de `SELECT *` (hors `COUNT(*)`).
- Une variable `vEnv` déclarée (`DECLARE vEnv varchar := 'DEV'` par
  exemple) : elle sera automatiquement réécrite (`DEV`/`QUA`/`PRD`) par le
  déploiement selon la branche cible — inutile de la modifier à la main
  avant une PR.
- **Une seule base par environnement** (`DEV`, `QUA`, `PRD`) ; les zones
  (`BROZ`/`BROZ_RESTRICTED`/`SILV`/`Gold`) sont des **schémas** à
  l'intérieur de cette base, pas des bases séparées. Référencer la base
  via `vEnv` (ex. `IDENTIFIER(:vEnv)`), jamais en dur.
- Pas de nom de base en dur (`DEV`/`QUA`/`PRD` utilisé tel quel ailleurs que
  dans la déclaration de la variable `vEnv`).
- Un warehouse référencé en dur (`WAREHOUSE = ...`, utilisé par les tables
  dynamiques et les tasks — cette clause n'accepte pas de variable de
  session) suit une convention différente : un warehouse non-prod est
  préfixé `NP_` (ex. `NP_COMPUTE_WH`, partagé par DEV et QUA), le même
  warehouse en prod n'a **pas** de préfixe (`COMPUTE_WH`). Le déploiement
  ajoute ou retire ce préfixe `NP_` automatiquement selon la cible — aucune
  contrainte du lint sur le nom lui-même, préfixé ou non dans le fichier.
- Un en-tête de commentaire (bloc `/* ... Auteur / Date / Description ... */`).
- Pas de mot de passe ni de clé privée en clair dans le script.

## 4. Dépendances entre scripts d'une même PR

L'ordre de déploiement entre les fichiers d'une PR est **détecté
automatiquement** : si le nom de l'objet créé par un script (le nom donné à
la variable utilisée dans le `CREATE ... IDENTIFIER(:var)`) apparaît dans
un autre script de la même PR, ce premier script est déployé avant. Rien à
faire dans le cas général — y compris pour un objet déjà déployé par une PR
précédente, qui n'a besoin d'aucune déclaration.

Dans les cas que cette détection ne peut pas voir (SQL dynamique, nom
construit morceau par morceau), ajouter dans l'en-tête du script concerné :
```sql
-- depends-on: NOM_OBJET
```
(plusieurs noms possibles, séparés par des virgules). L'ordre calculé et la
raison de chaque dépendance détectée sont affichés dans le résumé de la PR
dès le job `lint` — donc visibles avant toute validation manuelle.

Pour le détail du fonctionnement du lint et du déploiement eux-mêmes (tri,
réécriture de `vEnv`/warehouse...), voir le README de
[snowflake-admin](https://github.com/amine-ds/snowflake-admin).

## 5. Mise en place (comptes de service, Environments, secrets)

Tout le setup (comptes de service Snowflake, clés RSA, Environments GitHub
`qual`/`prod`, secrets) se fait dans
**[amine-ds/snowflake-admin](https://github.com/amine-ds/snowflake-admin)**,
pas ici — voir son README section 3. Ce dépôt n'a besoin d'aucune
configuration de secret ou d'Environment.
