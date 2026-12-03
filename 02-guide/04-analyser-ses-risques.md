# Chapitre 4 — Analyser ses risques avec EBIOS RM simplifiée

> **Objectif de l'étape** : identifier les quelques scénarios d'attaque qui menacent vraiment votre activité, décider lesquels sont inacceptables et choisir les mesures qui les réduisent. C'est ce qui permet de **justifier** chaque mesure au lieu de cocher une liste.
>
> **Livrable** (exemple CIM3V) : `01-smsi/08-analyse-risques-ebios-rm.md`
>
> **Durée indicative** : 4 demi-journées d'atelier, plus la préparation et la rédaction.
>
> **Prérequis** : la direction est engagée (chapitre 2) ; activités, SI et écosystème sont recensés (chapitre 3).

---

## 4.1 Est-ce obligatoire ?

| Référentiel | Exigence |
|---|---|
| NIS2 (art. 21) | Les mesures doivent être fondées sur une **approche « tous risques »** |
| ReCyF | L'analyse de risques formalisée (objectif 16) est **obligatoire seulement pour les entités essentielles** |
| ISO 27001 | L'appréciation et le traitement des risques sont **obligatoires** (§ 6.1.2, 6.1.3, 8.2, 8.3) |

Une entité importante pourrait donc se contenter d'appliquer les objectifs de ReCyF. **Nous recommandons quand même une analyse de risques**, pour trois raisons :
1. elle **hiérarchise** : on ne peut pas tout faire en même temps, et l'analyse dit par quoi commencer ;
2. elle **justifie** : face à l'ANSSI, à un client ou à votre direction, « nous l'avons fait parce que ce scénario était inacceptable » est un argument solide ;
3. elle **convainc** : un scénario concret (« un mot de passe volé suffit à chiffrer tous les serveurs et les sauvegardes ») mobilise bien plus qu'une liste d'exigences.

## 4.2 EBIOS RM en bref

EBIOS Risk Manager est la méthode d'analyse de risques de l'ANSSI (version 1.5 de septembre 2024, alignée sur l'ISO 27005:2022). Elle part **des attaquants et de leurs objectifs**, et non d'une liste de vulnérabilités. Elle compte cinq ateliers :

| Atelier | Question | Production |
|---|---|---|
| 1 — Cadrage et socle | Qu'est-ce qui compte pour nous et que craignons-nous ? | Valeurs métier, événements redoutés et gravité, écarts au socle de sécurité |
| 2 — Sources de risque | Qui pourrait nous attaquer, et pour quoi faire ? | Couples « source de risque / objectif visé » retenus |
| 3 — Scénarios stratégiques | Par où passeraient-ils, y compris par nos partenaires ? | Menace de l'écosystème, chemins d'attaque |
| 4 — Scénarios opérationnels | Comment, concrètement, et avec quelle probabilité ? | Modes opératoires, vraisemblance |
| 5 — Traitement | Que décidons-nous ? | Cartographie des risques, mesures, risques résiduels |

### Comment simplifier pour une PME
L'ANSSI ne publie pas de version « PME », mais la méthode s'adapte. **Gardez les cinq ateliers et réduisez le volume** :
- 4 à 6 valeurs métier, 5 à 8 événements redoutés ;
- 3 ou 4 couples « source de risque / objectif visé » ;
- 4 à 6 scénarios stratégiques ;
- des scénarios opérationnels décrits en **quatre phases** (connaître, rentrer, trouver, exploiter), sans arbre d'attaque détaillé ;
- quatre demi-journées d'atelier au total.

> ⚠️ **Piège : viser l'exhaustivité.** Une analyse de 80 pages que personne ne lit ne sert à rien. Dix scénarios bien choisis et compris par la direction valent mieux que cent scénarios théoriques.

## 4.3 Atelier par atelier

### Atelier 1 — Ce qui compte, ce que l'on craint
- **Les valeurs métier** sont ce que vous faites (réaliser des examens, facturer) et ce que vous détenez (les données des patients). Reprenez les activités du chapitre 3.
- **Les biens supports** sont ce sur quoi reposent ces valeurs : serveurs, NAS, logiciels, prestataires. Ils sont déjà dans votre inventaire.
- **Les événements redoutés** décrivent ce qui serait grave pour l'activité, **formulé en langage métier** : « arrêt des examens pendant plus de 24 h », et non « panne du serveur ». Chacun reçoit une **gravité** sur une échelle de 1 à 4, que la **direction** doit valider.
- **Le socle de sécurité** résume, objectif par objectif, votre écart avec le référentiel. Pour une entité NIS2, ce référentiel est **ReCyF** : c'est le lien direct entre l'analyse de risques et la conformité.

### Atelier 2 — Qui et pourquoi
Listez les attaquants possibles et ce qu'ils cherchent, puis retenez les plus pertinents. Dans la santé, les **cybercriminels** (rançongiciel, vol de données) et les **escrocs** (fraude au virement) arrivent en tête. Écartez explicitement les autres (hacktivistes, États…) en le justifiant.

> 💡 Les **erreurs** (courriel envoyé au mauvais destinataire, suppression accidentelle) ne sont pas des « sources de risque » au sens d'EBIOS. Traitez-les par le socle de sécurité et par un événement redouté dédié.

### Atelier 3 — Par où
C'est l'atelier le plus révélateur pour une PME, car **les attaquants passent souvent par les partenaires**. Évaluez chaque partie prenante selon quatre critères (dépendance, pénétration dans votre SI, maturité cyber, confiance) : celles qui sont **en zone de danger** méritent des mesures prioritaires. Dans l'exemple CIM3V, l'infogéreur, avec son accès permanent et son compte partagé, arrive en tête, devant les radiologues qui se connectent depuis leur ordinateur personnel.

Puis décrivez quelques **scénarios stratégiques** : source de risque → chemin (directement ou par une partie prenante) → événement redouté.

### Atelier 4 — Comment, et avec quelle probabilité
Pour chaque scénario, décrivez le mode opératoire en quatre phases (**connaître** la cible, **rentrer** dans le SI, **trouver** ce qui a de la valeur, **exploiter** : chiffrer, voler, détourner), puis cotez sa **vraisemblance** de 1 à 4.

**La vraisemblance, sans jargon.** C'est la réponse à la question : *« Avec ce que nous avons en place aujourd'hui, cette attaque a-t-elle de bonnes chances de réussir ? »* Une comparaison avec la sécurité d'un logement aide à se repérer :

| Niveau | Comme… | Pour l'attaquant |
|---|---|---|
| V4 — Quasi certain | une voiture ouverte, clés sur le contact | Rien ne l'arrête ; des outils automatiques suffisent |
| V3 — Très vraisemblable | une porte fermée à clé, mais une fenêtre ouverte à l'arrière | Un savoir-faire courant et un peu d'effort suffisent |
| V2 — Vraisemblable | une maison avec alarme, dont il faut connaître les habitudes des occupants | Il faut de la compétence ou une opportunité |
| V1 — Peu vraisemblable | une salle des coffres | Il faut des moyens importants pour un gain incertain |

L'échelle complète, avec des exemples tirés de CIM3V, figure dans l'analyse de risques (`01-smsi/08-analyse-risques-ebios-rm.md`, § 4.1).

> 💡 **Cotez la situation d'aujourd'hui**, pas celle que vous aurez après les mesures. En cas d'hésitation entre deux niveaux, **prenez le plus élevé** et notez pourquoi. **Les facteurs aggravants actuels** (pas de MFA, sauvegardes sur le même équipement…) justifient la cotation et désignent déjà les mesures.

### Atelier 5 — Décider
1. Placez les scénarios sur une **cartographie gravité × vraisemblance**.
2. Faites fixer par la **direction** les **critères d'acceptation** : quels risques sont inacceptables, à réduire, acceptables.
3. Choisissez les **mesures**, en rattachant chacune aux scénarios qu'elle réduit **et** à l'objectif ReCyF qu'elle sert.
4. Estimez le **risque résiduel** et faites-le **accepter formellement** par le dirigeant.

> 🔗 C'est ici que l'analyse de risques et la conformité se rejoignent : chaque mesure fait **à la fois** baisser un risque **et** progresser un objectif ReCyF. Les mesures prioritaires de CIM3V (MFA, sauvegarde déconnectée testée, comptes d'administration nominatifs, procédure incidents) réduisent quatre scénarios inacceptables et couvrent six objectifs ReCyF.

## 4.4 Comment l'IA a été utilisée dans cette étape

### Ce qui a fonctionné
- **La vérification préalable de la méthode** : l'IA a contrôlé la version en vigueur d'EBIOS RM (v1.5) et l'absence de version officielle pour les PME, puis proposé une version allégée conforme à l'esprit de la méthode.
- **Un premier jet complet des cinq ateliers**, produit à partir des livrables des étapes précédentes, sans nouvel entretien. Les constats des chapitres 0 à 3 (NAS multi-rôles, VPN sans MFA, compte partagé de l'infogéreur, informatique fantôme) et une **hypothèse** (usage détourné de la messagerie interne pour envoyer des données de santé à des patients) sont devenus des facteurs aggravants et des chemins d'attaque.
- **La cohérence d'ensemble** : chaque mesure est reliée aux scénarios, aux objectifs ReCyF et aux mesures de l'ISO 27001.

### Les points de vigilance
- **Un premier jet n'est pas une analyse de risques.** La valeur d'EBIOS RM vient des **ateliers**, de la discussion entre la direction, les métiers et la technique. Utilisez le jet de l'IA comme **support de discussion**, pas comme résultat final.
- **Les cotations sont des propositions.** La gravité appartient aux métiers et à la direction, la vraisemblance au RSSI et à l'infogéreur.
- **Les critères d'acceptation sont une décision de direction**, jamais de l'IA.
- **Confidentialité** : l'analyse décrit comment attaquer votre entreprise. Classez-la confidentielle et limitez sa diffusion.

### Prompts utilisés

**Prompt 1 : premier jet des cinq ateliers**
```
À partir de nos livrables (fiche d'identité, périmètre, recensement des activités
et des SI, cartographie, constats), produis un premier jet d'analyse de risques
EBIOS RM (v1.5) simplifiée pour une PME : 5 ateliers, 5 à 8 événements redoutés,
3 ou 4 couples SR/OV, 4 à 6 scénarios stratégiques, scénarios opérationnels en
4 phases. Propose des échelles de gravité et de vraisemblance adaptées à notre
activité. Utilise ReCyF (objectifs 1 à 15) comme socle de sécurité. Relie chaque
mesure aux scénarios, aux objectifs ReCyF et aux mesures de l'ISO 27001. Marque
les cotations comme propositions à valider en atelier.
```

**Prompt 2 : préparer un atelier**
```
Prépare l'atelier [n°] avec [participants] : objectifs, déroulé minuté pour une
demi-journée, questions à poser à chaque participant pour valider ou corriger le
premier jet, et décisions à obtenir en fin d'atelier.
```

**Prompt 3 : expliquer à la direction**
```
Résume cette analyse de risques en une page pour une direction non technique :
les 3 scénarios les plus graves racontés comme des histoires concrètes, ce qu'ils
coûteraient, les 5 mesures prioritaires et leur coût indicatif, et les décisions
attendues (critères d'acceptation, budget, acceptation des risques résiduels).
```

## 4.5 Check-list de fin d'étape

- [ ] Les valeurs métier et les biens supports sont identifiés
- [ ] Les événements redoutés sont formulés en langage métier, et leur gravité est validée par la direction
- [ ] Le socle de sécurité (écarts à ReCyF) est établi
- [ ] Les sources de risque sont retenues ou écartées avec justification
- [ ] Les parties prenantes de l'écosystème sont évaluées, et celles en zone de danger identifiées
- [ ] Les scénarios stratégiques et opérationnels sont décrits et cotés
- [ ] Les critères d'acceptation des risques sont fixés par la direction
- [ ] Les mesures sont reliées aux scénarios et aux objectifs ReCyF
- [ ] Les risques résiduels sont acceptés formellement par le dirigeant (compte rendu du comité)
- [ ] Les dates de réexamen sont fixées (opérationnel : annuel ; stratégique : tous les 3 ans)

## Sources
- ANSSI, *EBIOS Risk Manager — Le guide*, version 1.5 (septembre 2024) : [cyber.gouv.fr — mise à jour de la méthode](https://cyber.gouv.fr/actualites/lanssi-met-%C3%A0-jour-la-m%C3%A9thode-ebios-risk-manager/)
- Club EBIOS, FAQ TPE / PME
- ISO/CEI 27005:2022 ; ISO/CEI 27001:2022 § 6.1.2, 6.1.3, 8.2, 8.3
- ANSSI, *ReCyF* v2.5 du 17/03/2026, objectif 16 : [messervices.cyber.gouv.fr](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf)
- [Advens — Dernière version d'EBIOS RM](https://www.advens.com/media/gouvernance-conformite/ebios-risk-manager/)

➡️ **Étape suivante : chapitre 5, « Analyse de conformité ReCyF, déclaration d'applicabilité et plan de traitement »**
