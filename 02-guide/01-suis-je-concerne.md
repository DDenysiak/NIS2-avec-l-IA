# Chapitre 1 — Suis-je concerné par NIS2 ?

> **Objectif de l'étape** : déterminer, preuves à l'appui, si votre entreprise est soumise à NIS2 et dans quelle catégorie, puis en déduire ses obligations.
>
> **Livrable** : une *analyse d'assujettissement* validée par la direction. Exemple : `01-smsi/01-analyse-assujettissement.md` (CIM3V).
>
> **Durée indicative** : une demi-journée, plus l'échange avec l'expert-comptable.
>
> **Prérequis** : la fiche d'identité du chapitre 0, et en particulier ses rubriques A (taille) et B (activité, clients).

---

## 1.1 NIS2 en quelques mots

NIS2 est une **directive européenne** (2022/2555) qui oblige de nombreuses organisations à **gérer leurs risques cyber** et à **déclarer leurs incidents graves**. Elle remplace la directive NIS de 2016, qui ne visait qu'environ 300 « opérateurs de services essentiels » en France. NIS2 en concernerait **plus de 15 000**, dont beaucoup de PME et d'ETI qui n'ont jamais eu d'obligation de ce type.

Une directive doit être **transposée** dans chaque pays. En France, c'est le rôle du projet de **loi « Résilience »**, complété par des décrets et par un référentiel technique de l'ANSSI, **ReCyF**.

### Où en est-on ? (au 3 décembre 2026)
- **La loi n'est pas encore promulguée.** Le Sénat l'a adoptée en mars 2025, puis l'Assemblée nationale en première lecture le 17 novembre 2026, dans une rédaction différente. Il reste à passer par une commission mixte paritaire, puis par la promulgation et les décrets.
- **ReCyF existe en version 2.5 (17 mars 2026)**, sous la forme d'un « document de travail ».
- L'ANSSI annonce un **délai d'environ trois ans** pour atteindre la conformité après la publication des exigences.

> 💡 **Faut-il attendre la loi ?** Non. Les critères d'assujettissement viennent de la directive et ne changeront pas sur le fond. Les objectifs de ReCyF sont connus. Ce que vous ferez maintenant (gouvernance, inventaire, sauvegardes, gestion des accès…) sera utile quelle que soit la version finale. Il faut en revanche **dater vos analyses et prévoir de les revoir** à la publication des textes.

## 1.2 L'arbre de décision

```
1. Mon activité figure-t-elle dans l'annexe I ou II de NIS2 ?
   │   (énergie, transports, banque, santé, eau, numérique, administration,
   │    espace / poste, déchets, chimie, alimentation, industrie manufacturière,
   │    fournisseurs numériques, recherche…)
   ├── Non → a priori non concerné (sauf désignation) ──────► voir l'encadré 1.6
   └── Oui
        │
2. Quelle est ma taille ? (effectif, CA, bilan, en tenant compte du groupe)
   ├── Petite ou micro-entreprise → a priori non concerné, SAUF cas particuliers
   │                                  (seul fournisseur, impact majeur, désignation,
   │                                   certains services numériques) ──► encadré 1.6
   ├── Moyenne entreprise ──► ENTITÉ IMPORTANTE (annexe I ou II)
   └── Grande entreprise
        ├── Annexe I (hautement critique) ──► ENTITÉ ESSENTIELLE
        └── Annexe II (autre secteur critique) ──► ENTITÉ IMPORTANTE
```
*Arbre simplifié : certains types d'entités (fournisseurs DNS, prestataires de confiance, administrations, entités critiques…) obéissent à des règles propres.*

## 1.3 Calculer sa taille sans se tromper

La taille se détermine selon la **définition européenne des PME** (recommandation 2003/361/CE), qui n'est **pas** celle du droit du travail.

| Catégorie | Effectif | ET | Chiffre d'affaires | OU | Bilan |
|---|---|---|---|---|---|
| Micro | < 10 | | ≤ 2 M€ | | ≤ 2 M€ |
| Petite | < 50 | | ≤ 10 M€ | | ≤ 10 M€ |
| Moyenne | < 250 | | ≤ 50 M€ | | ≤ 43 M€ |
| Grande | au-delà | | | | |

**Lecture importante** : on reste « petite » tant que **l'un des deux** montants (chiffre d'affaires ou bilan) est sous le seuil. On devient « moyenne » si l'effectif dépasse 50, **ou si les deux montants dépassent 10 M€**.

### ⚠️ Les quatre pièges classiques
1. **Les associés qui travaillent dans l'entreprise comptent dans l'effectif**, comme les dirigeants-propriétaires. Dans un cabinet médical, juridique ou d'expertise, cela change tout.
2. **L'effectif se compte en unités de travail annuel** : un temps partiel à 50 % compte pour 0,5 ; les apprentis et les stagiaires ne comptent pas.
3. **Le groupe compte.** Si une autre société détient plus de 25 % de votre capital, ou si vous détenez plus de 25 % d'une autre, une partie ou la totalité de ses chiffres s'ajoute aux vôtres. Une filiale de 30 personnes d'un groupe de 2 000 personnes est une grande entreprise.
4. **Il faut deux exercices consécutifs** au-dessus ou en dessous des seuils pour changer de catégorie. Regardez les deux derniers bilans, pas seulement le dernier.

> 👉 **Faites valider les chiffres par votre expert-comptable.** C'est lui qui dispose des données exactes et qui connaît la structure du capital.

## 1.4 Entité essentielle ou importante : qu'est-ce que cela change ?

| | Entité importante (EI) | Entité essentielle (EE) |
|---|---|---|
| Objectifs ReCyF applicables | **1 à 15** | 1 à **20** |
| Exigences en plus pour les EE | — | Analyse de risques formalisée, audits, configuration sécurisée, administration depuis des postes dédiés, supervision de sécurité |
| Contrôle par l'ANSSI | **A posteriori** (après un incident ou un signalement) | Proactif (contrôles planifiés possibles) |
| Notification des incidents | Identique : 24 h / 72 h / 1 mois | Identique |
| Sanctions maximales (directive) | 7 M€ ou 1,4 % du CA mondial | 10 M€ ou 2 % du CA mondial |

Dans les deux cas, **la direction est personnellement responsable** : elle approuve les mesures, supervise leur mise en œuvre et doit être formée.

> 🏥 **Secteur santé : une obligation de signalement existe déjà.** Indépendamment de NIS2, l'article L.1111-8-2 du code de la santé publique impose aux établissements de santé et aux organismes et services exerçant des activités de prévention, de diagnostic ou de soins de **signaler leurs incidents graves de sécurité des SI** aux autorités sanitaires (ARS, avec l'appui du CERT Santé). Cela vaut aussi pour les centres d'imagerie et les laboratoires. Dans les faits, les petites structures le font rarement, souvent faute de connaître cette obligation. Une entité de santé soumise à NIS2 devra donc gérer **deux circuits de signalement**. On les intégrera dans la procédure de gestion des incidents.

## 1.5 ReCyF et ISO 27001 : pourquoi un SMSI, sans viser la certification

ReCyF est organisé en **objectifs de sécurité**, qui sont obligatoires, et en **moyens acceptables de conformité**, des mesures proposées par l'ANSSI qui ne sont pas obligatoires mais qui permettent de démontrer que l'objectif est atteint.

Les 15 objectifs applicables à une entité importante :

| # | Objectif ReCyF |
|---|---|
| 1 | Recensement des systèmes d'information |
| 2 | Mise en œuvre d'un cadre de gouvernance de la sécurité numérique |
| 3 | Maîtrise de l'écosystème (fournisseurs, prestataires) |
| 4 | Intégration de la sécurité numérique dans la gestion des ressources humaines |
| 5 | Maîtrise des systèmes d'information |
| 6 | Maîtrise des accès physiques aux locaux |
| 7 | Sécurisation de l'architecture des systèmes d'information |
| 8 | Sécurisation des accès distants |
| 9 | Protection contre les codes malveillants |
| 10 | Gestion des identités et des accès des utilisateurs |
| 11 | Maîtrise de l'administration des systèmes d'information |
| 12 | Identification et réaction aux incidents de sécurité |
| 13 | Continuité et reprise d'activité |
| 14 | Réaction aux crises d'origine cyber |
| 15 | Exercices, tests et entraînements |

> 🎯 **À retenir.** Ce guide ne vise **pas la certification ISO 27001**. Il s'agit de construire un SMSI **conforme à la norme**, utilisé comme **méthode** pour atteindre les objectifs de ReCyF et comme **cadre de preuve** en cas de contrôle.
>
> ReCyF (v2.5) ne cite l'ISO 27001 qu'à un seul endroit : un SMSI **certifié** peut servir de preuve pour l'objectif 2 (gouvernance), et pour l'objectif 16 (approche par les risques), réservé aux entités essentielles. Sans certificat, on démontre ces objectifs directement, avec les documents et les traces que produit justement le SMSI : politique, rôles, comptes rendus du comité, analyse de conformité, plan d'action.
>
> Pour les objectifs 3 à 15, **un SMSI n'est de toute façon pas une équivalence automatique**. C'est en revanche **le meilleur cadre pour les atteindre et le prouver** : inventaire, analyse de risques, déclaration d'applicabilité, plan de traitement, gestion des incidents, amélioration continue. Les mesures de l'annexe A de l'ISO 27001 recouvrent largement les thèmes des objectifs 3 à 15. Le niveau de détail technique de ReCyF (cloisonnement, administration, authentification multifacteur…) devra cependant être vérifié **mesure par mesure**. C'est le rôle de la matrice de correspondance construite tout au long de ce guide.
>
> Autre point notable : une entité importante n'est pas tenue de réaliser l'analyse de risques formalisée de l'objectif 16. Nous la ferons quand même (EBIOS RM simplifiée), parce que l'ISO 27001 l'exige et que c'est le seul moyen de choisir ses mesures de façon justifiée plutôt que de cocher une liste.

> 💼 **Et la certification ?** Elle n'est pas nécessaire pour être conforme à NIS2. Elle devient pertinente dans deux cas : **un client l'exige** (appels d'offres, grands comptes, exigences d'un donneur d'ordre), ou elle constitue **un argument commercial** face à la concurrence. Un SMSI réellement conforme à la norme rend alors la certification accessible, sans tout refaire.

## 1.6 📌 Encadré : « Je suis sous les seuils, je suis tranquille ? » Pas vraiment.

Une PME de 25 personnes qui réalise 4 M€ de chiffre d'affaires n'est pas soumise à NIS2. Pourtant, elle a de bonnes chances d'**en recevoir les exigences par ses clients**.

NIS2 oblige les entités essentielles et importantes à **maîtriser la sécurité de leur chaîne d'approvisionnement** (art. 21.2.d ; ReCyF objectif 3, « Maîtrise de l'écosystème »). En pratique, la clinique, l'hôpital, l'industriel ou la collectivité qui vous fait travailler va :
- vous envoyer des **questionnaires de sécurité** ;
- ajouter à vos contrats des **clauses de sécurité** : notification de vos incidents sous quelques heures, authentification multifacteur pour les accès à leur SI, droit d'audit, sauvegardes, localisation des données ;
- **privilégier les fournisseurs** capables de prouver leur niveau de sécurité.

**Ce qu'il est raisonnable de faire si vous êtes sous les seuils :**
1. Identifiez vos clients soumis à NIS2 et ce qu'ils vous demandent déjà.
2. Appliquez les **mesures d'hygiène essentielles** : sauvegardes déconnectées et testées, authentification multifacteur, mises à jour, comptes nominatifs, sensibilisation. Le guide d'hygiène informatique de l'ANSSI et le site cybermalveillance.gouv.fr sont de bons points de départ.
3. Utilisez **ReCyF comme grille de lecture**, sans viser l'exhaustivité.
4. Préparez une **réponse type** aux questionnaires de vos clients, en vous appuyant sur les chapitres suivants de ce guide.

Exemple : si CIM3V était restée sous les seuils, la clinique Saint-Aubin aurait exigé par contrat la sécurisation de l'accès de téléradiologie, la notification de ses incidents et un plan de continuité pour les examens de nuit. Cela représente une bonne partie du travail décrit dans ce guide.

## 1.7 Comment l'IA a été utilisée dans cette étape

### Ce qui a fonctionné
- **Le questionnement critique.** Dès le chapitre 0, l'IA a signalé qu'une entreprise de 20 à 30 personnes n'était a priori pas concernée, puis elle a proposé les trois façons de traiter la question : seuils financiers, groupe, exigences contractuelles.
- **La recherche documentaire.** L'IA a cherché en ligne l'état de la loi et la dernière version de ReCyF, puis **a lu le texte du référentiel lui-même** au lieu de s'en tenir aux articles de blog. C'est ainsi qu'elle a établi que ReCyF ne mentionne l'ISO 27001 que pour les objectifs 2 et 16, et seulement dans le cas d'un SMSI certifié. Beaucoup de commentaires présentent l'ISO 27001 comme une équivalence à NIS2, ce qui est trop rapide.
- **La mise en forme** du livrable : tableau des critères, calcul, conclusion, conséquences, actions.

### Les points de vigilance
- **Des sources contradictoires ou périmées.** Plusieurs pages web annonçaient la promulgation de la loi « au printemps 2026 », ce qui s'est révélé faux. Exigez des sources **datées**, privilégiez les sources officielles (ANSSI, Légifrance, Assemblée nationale, Sénat) et notez la date de votre analyse.
- **Les données de l'entreprise.** L'IA ne peut pas vérifier votre chiffre d'affaires ni la structure de votre capital : c'est le rôle de l'expert-comptable.
- **Les cas limites.** Désignation par l'autorité, groupe complexe, activités multiples : demandez l'avis d'un juriste ou de l'ANSSI.

### Prompts utilisés

**Prompt 1 : vérifier l'état du droit**
```
Recherche sur des sources officielles et datées (ANSSI, Légifrance, Assemblée
nationale, Sénat) l'état actuel de la transposition de NIS2 en France et la
dernière version du référentiel ReCyF. Pour chaque information, indique la date
et la source. Signale les informations contradictoires entre sources.
```

**Prompt 2 : analyser l'assujettissement**
```
À partir de la fiche d'identité ci-jointe, détermine si notre entreprise est
soumise à NIS2 et dans quelle catégorie. Procède critère par critère : secteur
(annexe et type d'entité), taille selon la recommandation 2003/361/CE (effectif
en UTA y compris les associés exerçants, CA, bilan, entreprises liées ou
partenaires, règle des deux exercices), cas particuliers indépendants de la taille.
Pour chaque critère, cite l'article applicable. Termine par les obligations qui en
découlent et les points à faire vérifier par un expert-comptable ou un juriste.
```

**Prompt 3 : traduire les obligations en actions**
```
Pour une entité [importante/essentielle], liste les obligations NIS2 (gouvernance,
mesures, notification, enregistrement) et les objectifs ReCyF applicables. Pour
chacun, indique ce que notre SMSI ISO 27001 couvrira et ce qu'il faudra vérifier
en plus. Distingue ce que ReCyF reconnaît formellement de ce qui relève d'une
simple proximité thématique.
```

## 1.8 Check-list de fin d'étape

- [ ] Le secteur et le type d'entité sont identifiés dans les annexes de NIS2
- [ ] L'effectif est calculé en UTA, associés exerçants compris
- [ ] Le CA et le bilan des **deux** derniers exercices sont confirmés par l'expert-comptable
- [ ] Les liens capitalistiques (entreprises liées ou partenaires) sont vérifiés
- [ ] Les cas particuliers (désignation, seul fournisseur) sont examinés
- [ ] Le test d'éligibilité de l'ANSSI est réalisé et sa capture archivée
- [ ] Les obligations et les actions qui en découlent sont listées
- [ ] L'analyse est datée, les sources réglementaires sont citées et une date de réexamen est fixée
- [ ] Le dirigeant a validé l'analyse et acté le lancement de la démarche

## Sources
- Directive (UE) 2022/2555 (NIS2) : eur-lex.europa.eu
- Recommandation 2003/361/CE (définition des PME) : eur-lex.europa.eu
- ANSSI, *ReCyF, Référentiel Cyber France*, v2.5 du 17/03/2026 (document de travail) : [messervices.cyber.gouv.fr](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf)
- État de la loi Résilience (synthèses consultées le 03/12/2026) : [pilote-nis2.fr](https://www.pilote-nis2.fr/guides/loi-resilience-nis2-france), [myrasecurity.com](https://www.myrasecurity.com/fr/savoir/nis2-loi-resilience/), [phinasoft.com](https://phinasoft.com/fr/blog/loi-resilience-transposition-nis-2-france/). À confirmer sur le dossier législatif officiel.
- Services ANSSI (test d'éligibilité, pré-enregistrement) : [meldis.fr — guide MonEspaceNIS2](https://meldis.fr/blog/nis2-monespacenis2-guide-inscription/), monespacenis2.cyber.gouv.fr

➡️ **Étape suivante : chapitre 2, « Engager la direction et définir le périmètre du SMSI »**
