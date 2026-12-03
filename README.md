# Aller vers la conformité NIS2 avec l'IA — guide et exemple de SMSI

Ce dépôt propose un **guide pratique** destiné à la personne qui, dans une PME ou une ETI française, doit mener son entreprise vers la conformité à la directive **NIS2** sans être spécialiste de la cybersécurité. Il montre comment s'appuyer sur une **IA générative** à chaque étape, avec ses apports et ses limites.

Le guide suit un **cas fictif complet** : **CIM3V**, un centre d'imagerie médicale de 30 personnes, *entité importante* au sens de NIS2. Toute la démarche a été menée avec une IA (Claude), en jouant le rôle d'une salariée non spécialiste. Elle a été relue par moi-même avec mon expérience en audits ISO27001 et HDS, sans retoucher les propositions de l'IA, seulement en l'orientant.

## Pour commencer
➡️ **[Lire le guide](02-guide/README.md)**

## Contenu du dépôt

| Dossier ou fichier | Contenu |
|---|---|
| [`02-guide/`](02-guide/README.md) | **Le guide**, en 7 chapitres : bilan initial avec l'IA, assujettissement, engagement de la direction, recensement, analyse de risques EBIOS RM, conformité et plan d'action, usage de l'IA pour les actions prioritaires |
| [`00-entreprise/`](00-entreprise/fiche-identite.md) | La fiche d'identité de l'entreprise fictive CIM3V |
| [`01-smsi/`](01-smsi/) | Les **livrables d'exemple** du SMSI (SMSI-01 à SMSI-11) : analyse d'assujettissement, note de cadrage, lettre d'engagement, contexte et périmètre, PSSI, recensement, cartographie, analyse de risques, analyse de conformité ReCyF, déclaration d'applicabilité, plan de traitement |
| [`01-smsi/outils/`](01-smsi/outils/) | Un script d'inventaire en lecture seule pour Proxmox VE, et un exemple de relevé transposé |
| [`03-correspondances/`](03-correspondances/matrice-recyf-iso27001.md) | La matrice de correspondance ReCyF ↔ ISO 27001:2022 ↔ NIS2 |
| [`CLAUDE.md`](CLAUDE.md) | Les **instructions permanentes** données à l'IA pendant le projet : un exemple concret de « règles du jeu » (chapitre 0, § 0.4) |

## Démarche retenue
- Construire un **SMSI conforme à l'ISO/CEI 27001:2022**, **sans viser la certification**, comme méthode et cadre de preuve pour NIS2.
- Atteindre les objectifs du référentiel **ReCyF** de l'ANSSI (version 2.5 du 17/03/2026).
- Analyser les risques avec **EBIOS Risk Manager** (v1.5), dans une version allégée adaptée à une PME.
- Principe constant : **l'IA propose, l'humain vérifie, un professionnel valide ce qui est critique, la direction décide.**

## ⚠️ Avertissements
- **Entreprise fictive.** CIM3V, ses sites, ses partenaires (clinique, centre hospitalier…) et ses salariés sont **imaginaires**. Toute ressemblance avec une structure existante serait fortuite. Les mentions « Confidentiel » dans les livrables font partie de l'exemple.
- **État du droit au 3 décembre 2026.** La loi « Résilience » transposant NIS2 en France n'était pas promulguée à cette date, et ReCyF n'était qu'un document de travail. **Vérifiez l'état des textes** avant toute utilisation.
- **Pas un avis juridique ni un audit.** Les livrables sont des exemples pédagogiques, produits en grande partie par une IA à partir d'hypothèses. Certains points sont volontairement laissés « à évaluer » : **une démarche réelle doit être accompagnée par des professionnels** (voir chapitre 6, § 6.4).
- **Référentiels cités.** ReCyF (ANSSI), EBIOS RM (ANSSI) et l'ISO/CEI 27001 ne sont pas reproduits dans ce dépôt. Consultez-les à leur source : [ReCyF v2.5](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf), [EBIOS RM](https://cyber.gouv.fr/actualites/lanssi-met-%C3%A0-jour-la-m%C3%A9thode-ebios-risk-manager/), [ISO](https://www.iso.org/fr/standard/27001). La déclaration d'applicabilité ne reprend que les intitulés des mesures de l'annexe A, dans une traduction de travail.

## Licence
- **Textes** (guide, livrables, matrice, fichiers Markdown) : [Creative Commons Attribution - Partage dans les mêmes conditions 4.0 International (CC BY-SA 4.0)](LICENSE). Vous pouvez les réutiliser et les adapter, y compris à des fins commerciales, en citant la source et en diffusant vos adaptations sous la même licence.
- **Script** `01-smsi/outils/collecte-inventaire.sh` : [licence MIT](01-smsi/outils/LICENSE).
