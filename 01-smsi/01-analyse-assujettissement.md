# Analyse d'assujettissement à NIS2 — CIM3V

| | |
|---|---|
| Référence | SMSI-01 |
| Version | 0.2 — 2026-12-03 |
| Statut | Relue (pilote et auditeur), **à valider par le président** |
| Rédaction | Responsable administrative et qualité (pilote du projet), avec assistance IA |
| Classification | Interne |
| Réexamen | À chaque clôture d'exercice comptable, à toute évolution de structure (rachat, entrée au capital, nouveau site), et **à la publication de la loi Résilience et de ses décrets** |

---

## 1. Objet
Déterminer si CIM3V est soumise à la directive (UE) 2022/2555 (NIS2) telle que transposée en droit français, et dans quelle catégorie (entité essentielle ou entité importante), afin d'en déduire ses obligations.

## 2. Cadre réglementaire au 2026-12-03

| Texte | État | Source |
|---|---|---|
| Directive (UE) 2022/2555 (NIS2) | En vigueur ; transposition attendue au 17/10/2024 | JOUE L 333 du 27/12/2022 |
| Projet de loi relatif à la résilience des infrastructures critiques et au renforcement de la cybersécurité (« loi Résilience ») | **Non promulgué.** Adopté par le Sénat (12/03/2025), puis par l'Assemblée nationale en 1re lecture (17/11/2026) dans une rédaction différente. Commission mixte paritaire, promulgation et décrets à venir | Dossier législatif Assemblée nationale / Sénat |
| ReCyF (Référentiel Cyber France), ANSSI | **Version 2.5 du 17/03/2026, document de travail** | [messervices.cyber.gouv.fr](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf) |
| Recommandation 2003/361/CE (définition des PME) | En vigueur ; sert de référence aux seuils NIS2 (art. 2 de la directive) | JOUE L 124 du 20/05/2003 |

> ⚠️ **Conséquence** : les obligations ne sont **pas encore opposables** en France. La présente analyse s'appuie sur la directive et sur le projet de loi ; elle sera revue dès la publication des textes définitifs. Les numéros d'articles du projet de loi peuvent changer.

## 3. Critère 1 : le secteur d'activité

| Question | Réponse | Justification |
|---|---|---|
| L'activité figure-t-elle dans les annexes de NIS2 ? | **Oui**, annexe I (secteurs hautement critiques), secteur 5 « Santé » | Type d'entité « prestataires de soins de santé » au sens de l'art. 3 g) de la directive 2011/24/UE, c'est-à-dire toute personne physique ou morale qui dispense légalement des soins de santé. Un centre de radiodiagnostic (NAF 86.22A) est dans ce cas |
| L'activité est-elle exercée dans l'UE ? | Oui | Établissement en France |

## 4. Critère 2 : la taille

### 4.1 Calcul de l'effectif (recommandation 2003/361/CE, annexe, art. 5)
L'effectif se compte en **unités de travail annuel (UTA)**. Il inclut les salariés, **les associés qui exercent une activité régulière dans l'entreprise** et en tirent des avantages financiers, ainsi que les propriétaires-exploitants. Les temps partiels comptent au prorata. Les apprentis et les stagiaires sont exclus.

| Catégorie | Personnes | UTA (hypothèse) |
|---|---|---|
| Salariés | 24 | 22,6 (4 temps partiels à 80 % et 1 à 50 %) |
| Radiologues associés exerçants | 6 | 6 |
| **Total** | **30** | **28,6** |

### 4.2 Données financières (dernier exercice clos, comptes annuels)

| Indicateur | Exercice N-1 | Exercice N-2 | Seuil « petite entreprise » |
|---|---|---|---|
| Chiffre d'affaires | 12,4 M€ | 11,8 M€ | ≤ 10 M€ |
| Total de bilan | 14,1 M€ | 13,2 M€ | ≤ 10 M€ |

### 4.3 Entreprises liées ou partenaires (recommandation, annexe, art. 3 et 6)
Les associés sont des personnes physiques, et CIM3V ne détient aucune participation. **Elle est donc autonome** : aucun cumul d'effectif ni de montant avec une autre entreprise.

### 4.4 Catégorie de taille
- Une **petite entreprise** emploie moins de 50 personnes **et** a un chiffre d'affaires **ou** un bilan inférieur ou égal à 10 M€.
- CIM3V emploie moins de 50 personnes, mais son chiffre d'affaires **et** son bilan dépassent tous deux 10 M€. **Elle n'est donc pas une petite entreprise.**
- Avec moins de 250 personnes, un chiffre d'affaires inférieur ou égal à 50 M€ et un bilan inférieur ou égal à 43 M€, **elle est une moyenne entreprise**.
- Les seuils sont dépassés sur **deux exercices consécutifs** : le changement de catégorie est donc acquis (recommandation, annexe, art. 4.2).

## 5. Critère 3 : cas particuliers indépendants de la taille

| Cas | CIM3V | Commentaire |
|---|---|---|
| Désignée « entité critique » (directive REC 2022/2557) | Non | — |
| Seul prestataire d'un service essentiel dans la zone | Non | D'autres centres d'imagerie existent dans le département |
| Perturbation du service pouvant avoir un impact important sur la santé publique, ou risque systémique | Non a priori | **Point de vigilance** : la téléradiologie de nuit pour la clinique et le partage d'IRM avec le CH rendent CIM3V importante localement. La désignation relève de l'autorité ; aucun élément ne la laisse présager |
| Administration publique | Non | Société privée |

## 6. Conclusion

> **CIM3V est une ENTITÉ IMPORTANTE au sens de NIS2.**
> Elle est une moyenne entreprise du secteur de la santé (annexe I). N'étant pas une grande entreprise et ne relevant d'aucun cas de désignation, elle n'est pas une entité essentielle.

Un **test d'éligibilité indicatif** de l'ANSSI (espace NIS2 de MesServicesCyber / MonEspaceNIS2) a permis de confronter ce résultat. Capture d'écran à archiver comme preuve.

## 7. Conséquences pour CIM3V

| Obligation | Fondement (directive) | Traduction française attendue | Traitement dans le SMSI |
|---|---|---|---|
| **S'enregistrer** auprès de l'ANSSI : coordonnées, secteur, adresses IP, États membres d'activité | Art. 3 et 27 | Espace NIS2 de l'ANSSI ; pré-enregistrement déjà possible | Action immédiate du plan (§ 8) |
| **Responsabilité de la direction** : approuver les mesures, superviser leur mise en œuvre, se former | Art. 20 | ReCyF objectif 2 (le dirigeant exécutif est responsable) | Politique, rôles, revue de direction |
| **Mesures de gestion des risques** cyber | Art. 21 | **ReCyF objectifs 1 à 15** (les objectifs 16 à 20 ne visent que les entités essentielles) | Analyse d'écarts, SoA, plan de traitement |
| **Notifier les incidents importants** : alerte précoce sous 24 h, notification sous 72 h, rapport final sous 1 mois | Art. 23 | Signalement à l'ANSSI (CERT-FR) | Procédure de gestion des incidents |
| **Supervision a posteriori** : contrôles déclenchés par un incident ou un signalement | Art. 33 | Contrôles de l'ANSSI | Conserver les preuves de conformité |
| **Sanctions** possibles | Art. 34 : plafond d'au moins 7 M€ ou 1,4 % du CA mondial pour une entité importante | Montants à confirmer dans la loi | — |

**Obligations voisines à articuler** (hors NIS2) : RGPD (données de santé, art. 9 ; analyse d'impact sur la protection des données), recours à un hébergeur certifié HDS pour toute externalisation de données de santé, **signalement des incidents graves de sécurité des SI aux autorités sanitaires** (art. L.1111-8-2 du code de la santé publique, qui vise notamment les organismes et services exerçant des activités de diagnostic ou de soins : **applicable à CIM3V**). Ce signalement passe par le portail de signalement des événements sanitaires et est traité par l'ARS et le CERT Santé. Il s'ajoute à la notification NIS2 à l'ANSSI. En pratique, les structures de cette taille l'ignorent souvent, exigences des clients soumis à NIS2 (clinique, CH).

## 8. Actions issues de cette analyse

| # | Action | Responsable | Échéance |
|---|---|---|---|
| A1-1 | Faire confirmer les chiffres (UTA, CA, bilan N-1 et N-2) par l'expert-comptable | Pilote | J+15 |
| A1-2 | Réaliser le test d'éligibilité de l'ANSSI et archiver le résultat | Pilote | J+7 |
| A1-3 | Se pré-enregistrer sur l'espace NIS2 de l'ANSSI | Pilote, avec validation du président | J+30 |
| A1-4 | Présenter cette analyse au président et aux associés, faire acter la démarche (décision de direction) | Président | Prochaine assemblée des associés |
| A1-5 | Mettre en place une veille sur la loi Résilience et ses décrets, puis réviser cette analyse | Pilote | Continu |
| A1-6 | Intégrer le **double signalement** (ANSSI au titre de NIS2, autorités sanitaires au titre de l'art. L.1111-8-2 du CSP) dans la future procédure de gestion des incidents | Pilote | Étape « incidents » |

## 9. Validation

| Rôle | Nom | Date | Décision |
|---|---|---|---|
| Président (dirigeant exécutif) | | | ☐ Validé ☐ À revoir |
