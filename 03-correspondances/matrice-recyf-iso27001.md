# Matrice de correspondance ReCyF ↔ NIS2 ↔ ISO 27001:2022

Version 0.2 — 2026-12-03 — état CIM3V issu de l'analyse de conformité (SMSI-09) ; colonne NIS2 à compléter
Source : ANSSI, ReCyF v2.5 du 17/03/2026 (document de travail) : [messervices.cyber.gouv.fr](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf).

## Légende
- **EI / EE** : objectif applicable aux entités importantes ou essentielles.
- **Reconnaissance formelle ISO** : ReCyF admet un SMSI **certifié** ISO 27001:2022 comme moyen acceptable de conformité. *CIM3V ne vise pas la certification* : cette colonne indique seulement où la norme est citée. Ces objectifs seront démontrés directement, par les documents et les traces du SMSI.
- **Correspondance ISO (préliminaire)** : proximité thématique proposée, **sans valeur d'équivalence**. Chaque moyen acceptable de conformité de ReCyF devra être confronté à la SoA mesure par mesure.
- **Articles NIS2** : à reprendre de la table de correspondance de ReCyF (p. 45-46). L'extraction texte de cette table est inexploitable ; à saisir depuis le PDF.

| # | Objectif ReCyF | EI | EE | Reconnaissance formelle ISO | Correspondance ISO 27001:2022 (préliminaire) | Articles NIS2 | État CIM3V |
|---|---|---|---|---|---|---|---|
| 1 | Recensement des SI | ✔ | ✔ | — | 5.9, 5.12, 4.3 | à saisir | **en cours** : SMSI-06 (premier jet, à valider en comité) |
| 2 | Cadre de gouvernance de la sécurité numérique | ✔ | ✔ | **Oui** | 4 à 10, 5.1 à 5.4, 5.31, 5.35, 5.36 | 20, 21.2.a, 21.2.f… (à confirmer) | **en cours** : SMSI-02 à 05 rédigés (2.A rôles, 2.B PSSI) ; 2.C (analyse de conformité, plan d'action) à J3 ; 4 politiques thématiques à produire |
| 3 | Maîtrise de l'écosystème | ✔ | ✔ | — | 5.19 à 5.23 | 21.2.d | 3.A en cours (SMSI-07 § 1) ; 3.B non conforme (aucune clause contractuelle) |
| 4 | Sécurité numérique dans la gestion RH | ✔ | ✔ | — | 6.1 à 6.6 | 21.2.g, 21.2.i | ❌ 5/5 non conformes (SMSI-09) |
| 5 | Maîtrise des SI | ✔ | ✔ | — | 8.8, 8.19, 8.32, 5.9 | 21.2.e | 5.A en cours (SMSI-07 § 2-4, versions à relever) ; 5.B (veille, correctifs) à traiter |
| 6 | Maîtrise des accès physiques aux locaux | ✔ | ✔ | — | 7.1 à 7.4 | 21.2.i | 1 partiel, 1 à évaluer (SMSI-09) |
| 7 | Sécurisation de l'architecture | ✔ | ✔ | — | 8.20 à 8.22, 8.27 | 21.2.e | ❌ 5/6 ; pare-feu dédié exigé (7.B.4) |
| 8 | Sécurisation des accès distants | ✔ | ✔ | — | 6.7, 8.5, 8.20 | 21.2.j | 1 partiel, 1 non conforme ; MFA (8.3, EE) retenue volontairement |
| 9 | Protection contre les codes malveillants | ✔ | ✔ | — | 8.7, 8.23 | 21.2.e | 2 partiels, 2 non conformes, 1 à évaluer |
| 10 | Gestion des identités et des accès | ✔ | ✔ | — | 5.15 à 5.18, 8.5 | 21.2.i, 21.2.j | 1 ✅, 4 partiels, 9 non conformes, 2 à évaluer |
| 11 | Maîtrise de l'administration | ✔ | ✔ | — | 8.2, 8.18, 8.15 | 21.2.i | ❌ 4/5 |
| 12 | Identification et réaction aux incidents | ✔ | ✔ | — | 5.24 à 5.28, 6.8, 8.15, 8.16 | 21.2.b, art. 23 | ❌ 2/2 ; procédure 12.1 (EE) retenue volontairement |
| 13 | Continuité et reprise d'activité | ✔ | ✔ | — | 5.29, 5.30, 8.13, 8.14 | 21.2.c | 2 partiels, 2 non conformes |
| 14 | Réaction aux crises d'origine cyber | ✔ | ✔ | — | 5.24, 5.26, 5.29 | 21.2.c | ❌ 4/4 |
| 15 | Exercices, tests et entraînements | ✔ | ✔ | — | 5.30, 6.3, 8.13 | 21.2.f, 21.2.g | ❌ 1/1 |
| 16 | Approche par les risques | — | ✔ | **Oui** (et PACS qualifié) | 6.1.2, 6.1.3, 8.2, 8.3 | 21.2.a | hors obligation (EI) ; **réalisé volontairement** : SMSI-08 (EBIOS RM, premier jet) |
| 17 | Audit de la sécurité des SI | — | ✔ | — | 9.2, 5.35, 8.34 | 21.2.f | hors obligation (EI) |
| 18 | Configuration sécurisée des ressources | — | ✔ | — | 8.9 | 21.2.e | hors obligation (EI) |
| 19 | Administration depuis des ressources dédiées | — | ✔ | — | 8.2, 8.18 | 21.2.e | hors obligation (EI) |
| 20 | Supervision de la sécurité | — | ✔ | — | 8.15, 8.16 | 21.2.b | hors obligation (EI) |
