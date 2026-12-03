# Guide — Aller vers la conformité NIS2 avec l'aide de l'IA

*Un parcours pas à pas pour la personne qui, dans une PME ou une ETI, hérite du sujet NIS2 sans être spécialiste de la cybersécurité.*

Ce guide suit un cas fictif mais réaliste : **CIM3V**, un centre d'imagerie médicale de 30 personnes, **entité importante** au sens de NIS2. Sa pilote, la responsable administrative et qualité, construit avec l'aide d'une IA un système de management de la sécurité de l'information (SMSI) **conforme à l'ISO 27001**, sans viser la certification, pour atteindre les objectifs du référentiel **ReCyF** de l'ANSSI.

Chaque chapitre explique **pourquoi** et **comment** mener l'étape, avec l'exemple CIM3V (dossier `01-smsi/`), les **prompts** utilisés, ce que l'IA a bien fait et les **points de vigilance**.

## Sommaire

| Chapitre | Sujet | Livrables d'exemple |
|---|---|---|
| [0](00-bilan-initial-avec-ia.md) | Faire le bilan de son entreprise et de son SI avec l'IA, et fixer les règles du jeu à l'IA | Fiche d'identité, `CLAUDE.md` |
| [1](01-suis-je-concerne.md) | Suis-je concerné par NIS2 ? | SMSI-01 Analyse d'assujettissement |
| [2](02-engager-direction-perimetre.md) | Engager la direction et poser le cadre du SMSI | SMSI-02 à 05 : cadrage, lettre d'engagement, contexte et périmètre, PSSI et rôles |
| [3](03-recenser-si-et-actifs.md) | Recenser ses activités, ses SI et son écosystème | SMSI-06, 07 et le script de collecte d'inventaire |
| [4](04-analyser-ses-risques.md) | Analyser ses risques avec EBIOS RM simplifiée | SMSI-08 |
| [5](05-conformite-soa-plan.md) | Analyse de conformité ReCyF, déclaration d'applicabilité, plan de traitement | SMSI-09, 10, 11 |
| [6](06-ia-pour-les-actions-p1.md) | Utiliser l'IA pour réaliser les actions prioritaires | — |

## Avertissements
- **État du droit au 3 décembre 2026** : la loi « Résilience » transposant NIS2 n'est pas encore promulguée, et ReCyF est en version 2.5 (document de travail). Vérifiez l'état des textes avant toute utilisation.
- **CIM3V et ses partenaires sont fictifs.**
- **L'IA ne remplace pas un accompagnement professionnel** (chapitre 6, § 6.4). Ce guide vise à vous rendre autonome pour structurer la démarche, et efficace avec les experts qui vous accompagneront.
