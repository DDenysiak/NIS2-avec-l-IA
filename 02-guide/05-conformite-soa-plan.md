# Chapitre 5 — Mesurer ses écarts et planifier : analyse de conformité, déclaration d'applicabilité, plan de traitement

> **Objectif de l'étape** : savoir précisément où vous en êtes par rapport à ReCyF et à l'ISO 27001, puis décider **quoi faire, qui le fait, quand et pour combien**.
>
> **Livrables** (exemples CIM3V) :
> - Analyse de conformité ReCyF : `01-smsi/09-analyse-conformite-recyf.md`
> - Déclaration d'applicabilité (SoA) : `01-smsi/10-declaration-applicabilite.md`
> - Plan de traitement : `01-smsi/11-plan-de-traitement.md`
>
> **Durée indicative** : 3 à 5 jours, dont une journée avec l'infogéreur pour vérifier les statuts.
>
> **Prérequis** : l'analyse de risques (chapitre 4).

---

## 5.1 Trois documents, un seul plan

| Document | Question | Exigé par |
|---|---|---|
| **Analyse de conformité ReCyF** | Où en sommes-nous, mesure par mesure, par rapport à ce que l'ANSSI attend ? | ReCyF objectif 2 (2.C) |
| **Déclaration d'applicabilité (SoA)** | Quelles mesures de l'annexe A de l'ISO 27001 appliquons-nous, pourquoi, et où en sommes-nous ? | ISO 27001 § 6.1.3 |
| **Plan de traitement** | Que faisons-nous, qui, quand, avec quel budget ? | ReCyF 2.C.3, ISO 27001 § 6.1.3, EBIOS RM atelier 5 |

```
 Analyse de risques ──► mesures T1…T12 ──┐
 (chapitre 4)                             │
                                          ├──► PLAN DE TRAITEMENT (PT-01…PT-32)
 Analyse de conformité ReCyF ──► écarts ──┤     priorité, responsable, échéance, budget
                                          │
 Déclaration d'applicabilité ──► mesures ─┘
```

Les trois documents alimentent **un seul plan**. Chaque action indique son origine : un risque, un écart ReCyF ou une mesure de l'ISO. Ainsi, quand l'action est réalisée, on sait ce qu'elle fait progresser, et on peut le prouver.

## 5.2 L'analyse de conformité ReCyF

### Comment faire
1. **Partez du texte de ReCyF**, et non d'un résumé. Seuls les **moyens acceptables attendus de votre catégorie** (entité importante ou essentielle) sont à évaluer.
2. Pour chaque mesure, notez un **statut** (conforme, partiel, non conforme, à évaluer), un **constat** factuel et l'**action** qui corrigera l'écart.
3. Faites **vérifier les statuts par la personne qui connaît le terrain** (l'infogéreur pour la technique). Un statut « conforme » doit pouvoir être **prouvé** : un document, une capture d'écran, un journal.

> ⚠️ **Piège : l'autosatisfaction.** « Nous avons un antivirus » ne suffit pas. Est-il sur tous les postes ? À jour ? Qui le vérifie ? Dans le doute, cotez « partiel » ou « à évaluer ».

### Ce que l'exemple CIM3V enseigne
Sur 77 mesures attendues, CIM3V n'en remplit qu'une, et 48 sont non conformes. C'est **normal pour une PME qui démarre**, et ce n'est pas une catastrophe : beaucoup d'écarts se corrigent **par de l'organisation et de la documentation** (charte, procédures, listes, revues annuelles), donc à faible coût.

L'analyse détaillée du texte a aussi révélé **quatre subtilités** de ReCyF v2.5 qu'un résumé n'aurait pas montrées :

| Constat | Conséquence |
|---|---|
| **L'authentification multifacteur sur les accès distants n'est attendue que des entités essentielles** (mesure 8.3) | Une entité importante pourrait s'en passer « sur le papier ». L'analyse de risques la rend pourtant **prioritaire** : c'est la mesure la plus efficace contre les rançongiciels. NIS2 la cite d'ailleurs explicitement (art. 21.2.j). |
| **Le filtrage doit passer par un pare-feu dédié** (mesure 7.B.4, attendue des entités importantes) | Le pare-feu intégré à un NAS ou à une box ne suffit pas. |
| **L'usage d'équipements personnels est admis pour une entité importante** (9.1), s'il est défini et contrôlé | C'est une décision à prendre au regard des risques : CIM3V l'encadre par un bastion, sans données sur le poste. |
| **La procédure de traitement des incidents n'est attendue que des entités essentielles** (12.1) | L'obligation de notifier sous 24 h (art. 23 de NIS2) vaut pour tous : sans procédure, impossible de la respecter. |

> 🎯 **Leçon** : la conformité au référentiel est un **minimum**. C'est l'analyse de risques qui dit **par où commencer** et **ce qu'il faut faire en plus**.

## 5.3 La déclaration d'applicabilité (SoA)

La SoA reprend les **93 mesures de l'annexe A** de l'ISO 27001:2022. Pour chacune, elle indique :
- si elle est **applicable** ;
- **pourquoi** elle l'est : elle réduit un risque, ou elle répond à une obligation légale, réglementaire ou contractuelle ;
- son **état de mise en œuvre** ;
- les **références** (objectif ReCyF, action du plan).

**Les exclusions doivent être rares et justifiées.** Pour une PME qui ne développe pas de logiciel, on peut exclure les mesures propres au développement (8.25, 8.28, 8.30), à condition d'expliquer comment les logiciels **achetés** sont couverts.

> 💡 La SoA est le document qu'un client, un auditeur ou l'ANSSI demandera en premier pour comprendre votre dispositif. Elle doit se lire seule : chaque ligne doit être compréhensible sans avoir lu l'analyse de risques.

## 5.4 Le plan de traitement

### Ce qu'il doit contenir
Pour chaque action : **ce qu'il faut faire**, son **origine**, l'**objectif ReCyF** concerné, un **responsable** (une personne, pas « l'informatique »), une **échéance**, un **budget**. ReCyF exige au minimum l'échéance et le responsable (2.C.3).

### Prioriser
Classez les actions en trois niveaux :
- **P1 (3 mois)** : les risques inacceptables et les obligations immédiates. Dans l'exemple CIM3V, il s'agit de la MFA, de la sauvegarde déconnectée testée, des comptes nominatifs, de la procédure incidents, de la charte et de la sensibilisation.
- **P2 (12 mois)** : la conformité ReCyF et les chantiers techniques plus lourds (pare-feu dédié, cloisonnement, plan de reprise).
- **P3 (24 mois)** : l'amélioration continue (exercices, audit).

> 💡 **Les gains rapides d'abord.** Une partie des actions P1 ne coûte presque rien : changer les mots de passe par défaut, créer des comptes nominatifs, rédiger une procédure de contre-appel avant tout changement de RIB. Elles montrent dès le premier comité que la démarche avance.

> 📌 **PME sous les seuils** : un plan d'une dizaine d'actions, centré sur les P1 de l'exemple, répond déjà à l'essentiel des questionnaires de vos clients.

### Suivre
Le plan n'a de valeur que s'il est **suivi** : son avancement est examiné à **chaque comité sécurité**, et les retards sont arbitrés par la direction. Le compte rendu du comité est la preuve de ce suivi.

## 5.5 Comment l'IA a été utilisée dans cette étape

### Ce qui a fonctionné
- **La lecture intégrale du référentiel.** L'IA a extrait le texte des objectifs 1 à 15 de ReCyF, compté les mesures applicables à une entité importante et repéré les quatre subtilités du § 5.2.
- **L'honnêteté sur les limites de l'extraction.** La mise en page du PDF rend ambiguë l'attribution « EI / EE » de quelques mesures. L'IA les a signalées ⚠ pour vérification sur le document original, plutôt que de trancher au hasard.
- **La cohérence des trois documents.** Tous les renvois sont croisés (écart ReCyF → action ; mesure de la SoA → action ; mesure de risque → action), puis vérifiés automatiquement : chaque action citée existe dans le plan, et les totaux des tableaux sont recalculés.
- **Un premier jet complet** : 77 mesures ReCyF évaluées, 93 mesures de la SoA, 32 actions priorisées et budgétées.

### Les points de vigilance
- **Les statuts sont des propositions fondées sur ce que l'IA sait**, c'est-à-dire ce que vous lui avez dit. Ils doivent être **vérifiés sur le terrain** et appuyés par des preuves.
- **Les budgets sont des ordres de grandeur.** Faites établir des devis.
- **Les échéances doivent être réalistes** pour votre organisation. Un plan intenable démotive : mieux vaut décaler une P2 que tout rater.
- **Les décisions reviennent à la direction** : priorités, budget, acceptation des risques résiduels.

### Prompts utilisés

**Prompt 1 : analyse de conformité**
```
Voici le texte du référentiel ReCyF (version jointe). Pour une entité
[importante/essentielle], liste les moyens acceptables de conformité qui nous sont
attendus, objectif par objectif. Pour chacun, propose un statut (conforme, partiel,
non conforme, à évaluer) à partir de nos livrables, avec un constat factuel.
Signale toute ambiguïté de lecture du texte au lieu de trancher. Termine par un
tableau de synthèse et par les exigences surprenantes ou mal connues.
```

**Prompt 2 : déclaration d'applicabilité**
```
Établis la déclaration d'applicabilité des 93 mesures de l'annexe A de l'ISO
27001:2022 : applicabilité, justification (risque, obligation légale, contractuelle,
NIS2/ReCyF), état de mise en œuvre, références. Les exclusions doivent être
justifiées et indiquer comment le besoin reste couvert.
```

**Prompt 3 : plan de traitement**
```
Consolide en un plan unique les mesures de l'analyse de risques, les écarts ReCyF
et les mesures de la SoA. Pour chaque action : description, origine, objectif ReCyF,
responsable (une fonction précise), échéance, budget indicatif marqué « hypothèse ».
Priorise en P1 (3 mois), P2 (12 mois), P3 (24 mois). Vérifie que chaque écart
renvoie à une action existante et que les totaux sont justes.
```

## 5.6 Check-list de fin d'étape

- [ ] Toutes les mesures ReCyF attendues de votre catégorie sont évaluées, avec un constat factuel
- [ ] Les statuts sont vérifiés sur le terrain ; les « conformes » sont prouvés
- [ ] Les ambiguïtés de lecture du référentiel sont levées sur le document original
- [ ] La SoA couvre les 93 mesures ; les exclusions sont justifiées
- [ ] Chaque écart et chaque mesure applicable non réalisée renvoient à une action du plan
- [ ] Chaque action a un responsable nommé, une échéance et un budget estimé
- [ ] Les priorités découlent de l'analyse de risques
- [ ] La direction a approuvé le plan, la SoA et les risques résiduels
- [ ] Le suivi du plan est inscrit à l'ordre du jour de chaque comité sécurité

## Sources
- ANSSI, *ReCyF* v2.5 du 17/03/2026, objectifs 1 à 15 (document de travail) : [messervices.cyber.gouv.fr](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf)
- ISO/CEI 27001:2022, § 6.1.3 et annexe A
- Directive (UE) 2022/2555, art. 21 et 23

➡️ **Étape suivante : chapitre 6, « Utiliser l'IA pour réaliser les actions prioritaires »**
