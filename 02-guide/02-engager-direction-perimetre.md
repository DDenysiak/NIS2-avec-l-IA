# Chapitre 2 — Engager la direction et poser le cadre du SMSI

> **Objectif de l'étape** : obtenir la décision et l'engagement de la direction, définir le périmètre, l'organisation et la politique de sécurité. C'est le socle de gouvernance exigé par NIS2 (art. 20) et par l'objectif 2 de ReCyF.
>
> **Livrables** (exemples CIM3V) :
> - Note de cadrage : `01-smsi/02-note-de-cadrage.md`
> - Lettre d'engagement de la direction : `01-smsi/03-lettre-engagement-direction.md`
> - Contexte, parties intéressées, périmètre : `01-smsi/04-contexte-parties-interessees-perimetre.md`
> - Politique de sécurité et organisation : `01-smsi/05-politique-securite-et-roles.md`
>
> **Durée indicative** : 3 à 5 jours de travail étalés sur un mois, y compris les réunions avec la direction.
>
> **Prérequis** : la fiche d'identité (chapitre 0) et l'analyse d'assujettissement (chapitre 1).

---

## 2.1 Pourquoi la direction d'abord ?

Avec NIS2, la cybersécurité n'est plus « l'affaire de l'informaticien ». **Les dirigeants doivent approuver les mesures, superviser leur mise en œuvre et se former**, et ils peuvent être tenus pour responsables en cas de manquement (art. 20). ReCyF le traduit très directement : *« le dirigeant exécutif de l'entité est responsable de la sécurité numérique au sein de son entité »* (objectif 2).

Sans décision de la direction, vous n'aurez ni temps, ni budget, ni légitimité pour demander à vos collègues ou à vos prestataires de changer leurs habitudes. **N'allez pas plus loin tant que cette étape n'est pas franchie.**

> 🔗 ISO 27001 § 5.1 (leadership et engagement), § 5.2 (politique), § 5.3 (rôles) ; NIS2 art. 20 ; ReCyF objectif 2 (2.A, rôles ; 2.B, politique).

## 2.2 Convaincre la direction : la note de cadrage

La note de cadrage est **le document qui obtient la décision**. Elle doit tenir en quelques pages et répondre à cinq questions :

| Question | Ce qu'il faut y mettre |
|---|---|
| Pourquoi ? | L'obligation légale (chapitre 1), les exigences des clients, **le risque concret** (que se passe-t-il si tout s'arrête demain ?), les obligations existantes non tenues |
| Quoi ? | Les objectifs, formulés de façon mesurable |
| Qui ? | Le sponsor, le pilote, l'appui externe, le temps demandé à chacun |
| Quand ? | Des jalons réalistes. Le premier cycle complet prend généralement 12 à 18 mois dans une PME |
| Combien ? | Un budget indicatif, comparé au coût d'un incident |

**Conseils pour convaincre une direction non technique :**
- **Parlez métier, pas technique.** « Si le serveur est chiffré, nous ne pouvons plus réaliser d'examens pendant trois semaines » porte plus que « le NAS est un point unique de défaillance ».
- **Partez de leurs responsabilités.** Le dirigeant est personnellement responsable, et ses clients vont exiger des garanties.
- **Proposez des victoires rapides.** L'authentification multifacteur sur les accès distants et une sauvegarde déconnectée testée coûtent peu et réduisent fortement le risque.
- **Terminez par une liste de décisions à prendre**, et non par une conclusion vague.

> ⚠️ **Piège : chiffrer le budget au hasard.** Indiquez des fourchettes et marquez-les « hypothèse ». Le budget réel découlera de l'analyse de risques. Il vaut mieux demander une enveloppe pour l'année 1 et revenir avec un plan chiffré.

## 2.3 La lettre d'engagement

C'est un texte court, **signé par le dirigeant et diffusé à tout le personnel et aux prestataires**. Elle sert à trois choses :
1. elle **prouve l'engagement** de la direction (élément de preuve pour l'ISO 27001 et lors d'un contrôle de l'ANSSI) ;
2. elle **donne de la légitimité** au pilote, qui est nommé dans la lettre ;
3. elle **fixe le ton** : la sécurité protège les patients ou les clients, et ce n'est pas une contrainte administrative.

**Ce qu'elle doit contenir :** la reconnaissance de la responsabilité du dirigeant, l'engagement de respecter NIS2 et les autres réglementations, l'engagement d'allouer des ressources, de superviser et de se former, le principe du **signalement sans blâme**, et ce qui est attendu de chacun.

> 💡 Le principe du « signalement sans blâme » est essentiel. Un salarié qui craint d'être sanctionné pour avoir cliqué sur un lien malveillant ne le dira pas, et vous perdrez les heures précieuses qui comptent pour la notification en 24 h.

## 2.4 Le contexte et les parties intéressées

### Le contexte (§ 4.1)
Listez les **enjeux externes** (réglementation, menaces, marché, technologies, assurance) et **internes** (gouvernance, ressources, culture, état du SI, finances), puis, pour chacun, **leur effet sur la sécurité**. Votre fiche d'identité du chapitre 0 contient déjà presque tout.

### Les parties intéressées (§ 4.2)
Identifiez qui attend quelque chose de votre sécurité : patients ou clients, autorités, partenaires, salariés, prestataires, assureur… Pour chacun, notez :
- ses **attentes** ;
- si elles sont **légales ou contractuelles**, donc obligatoires ;
- si votre SMSI les **prend en compte**.

> 💡 Ce tableau est un excellent outil de **veille réglementaire**. Dans l'exemple CIM3V, il fait apparaître qu'une même cyberattaque peut entraîner **trois notifications différentes** : à l'ANSSI (NIS2), à l'ARS (code de la santé publique) et à la CNIL (RGPD). Chacune a son propre délai.

## 2.5 Le périmètre : le choix le plus structurant

Le périmètre dit **ce que couvre votre SMSI** : activités, sites, personnes, systèmes, données.

### Pour NIS2 : visez toute l'entreprise
ReCyF s'applique à **l'ensemble des systèmes d'information** de l'entité. Un périmètre restreint (« seulement la production » ou « seulement le site principal ») laisse donc des SI soumis à NIS2 **sans pilotage ni preuves**. Les périmètres réduits qu'on rencontre parfois viennent de démarches de certification ISO à visée commerciale. Ils n'ont pas de sens ici. Dans une PME, le périmètre « toute l'entreprise » est en général le plus simple **et** le plus cohérent.

### Préciser les frontières
- **Ce qui est inclus**, par catégorie (sites, personnes, applications, infrastructure, données).
- **Les services externalisés** : ils sont inclus au titre de la **maîtrise du fournisseur** (contrat, contrôle, interfaces), même si vous n'en gérez pas l'exploitation.
- **Les interfaces** : les SI de vos clients ou partenaires ne font pas partie de votre périmètre, mais vos comptes et vos postes qui y accèdent, si.
- **Les exclusions**, toujours justifiées. S'il n'y en a pas, dites-le explicitement.

> ⚠️ **Piège : oublier le télétravail et les équipements métier.** Les postes à domicile (ici, la télé-interprétation des radiologues) et les équipements spécifiques (ici, les modalités d'imagerie, maintenues à distance par les constructeurs) sont souvent les maillons faibles. Ils doivent figurer explicitement dans le périmètre.

## 2.6 L'organisation : qui fait quoi ?

ReCyF demande une **organisation adaptée** et donne des exemples : la désignation d'un responsable de la sécurité numérique, l'établissement d'un RACI, la mise en place d'une comitologie. Pour une PME sans service informatique, le modèle suivant fonctionne bien :

```
            Dirigeant  ── décide, approuve, accepte les risques
                │
         Comité sécurité (trimestriel)
                │
   ┌────────────┼──────────────────┐
 Pilote interne   RSSI externe        Référent métier
 (anime)          (conseille,         (impact sur l'activité)
                   contrôle)
                │
          Infogéreur ── met en œuvre (ne se contrôle pas lui-même)
```

**Trois règles à respecter :**
1. **Séparer exécution et contrôle.** Si votre infogéreur est aussi votre « RSSI », il se contrôle lui-même. C'est un conflit d'intérêts classique, que l'auditeur relèvera.
2. **Formaliser les rôles dans un RACI** : qui réalise, qui approuve, qui est consulté, qui est informé.
3. **Créer une instance qui laisse des traces.** Le comité sécurité, avec ses comptes rendus, est **la preuve que la direction supervise**. Pas de compte rendu, pas de preuve.

> 📌 **PME sous les seuils** : un point sécurité trimestriel en réunion de direction, avec un court compte rendu, suffit pour commencer.

## 2.7 La politique de sécurité (PSSI)

La PSSI est un document **court et stable** : quelques pages qui fixent les orientations et ne changent pas tous les mois. Les règles détaillées vont dans les **politiques thématiques** et les procédures.

**ReCyF fixe son contenu minimal** (objectif 2) :
- l'organisation et les **rôles du personnel interne et externe** (prestataires compris) ;
- les **orientations et objectifs** de sécurité, déclinés de la stratégie de l'entreprise ;
- l'**engagement du dirigeant** à assurer la sécurité et à respecter les exigences légales, **notamment NIS2** ;
- la prise en compte des **spécificités du secteur**.

Elle doit être **approuvée par le dirigeant**, **revue au moins une fois par an**, et déclinée **au minimum** en politiques sur : **le chiffrement, le contrôle d'accès physique et logique, la revue de l'application des mesures, la gestion des comptes**.

> 💡 **Des objectifs mesurables.** L'ISO 27001 (§ 6.2) exige des objectifs de sécurité mesurables. Choisissez-en peu (5 à 8), simples à mesurer et liés aux risques principaux, par exemple : « 100 % des accès distants avec MFA », « un test de restauration par trimestre ». Ils serviront d'indicateurs au comité sécurité.

## 2.8 Comment l'IA a été utilisée dans cette étape

### Ce qui a fonctionné
- **Les décisions de cadrage prises par questions à choix multiples** (périmètre, RSSI, instance de pilotage, livrables), en appliquant les règles du jeu fixées au chapitre 0 : quatre questions, une option recommandée, une justification pour chacune. L'utilisateur a nuancé une réponse (« le comité est à créer, il n'existe pas aujourd'hui »), et l'IA l'a prise en compte dans les documents.
- **La lecture du texte de ReCyF** avant la rédaction : le contenu minimal de la PSSI et les quatre politiques thématiques obligatoires viennent directement du référentiel, et non d'une approximation.
- **Le repérage d'un point non prévu** : en rédigeant les parties intéressées, l'IA a signalé que la désignation d'un DPO était probablement obligatoire (données de santé à grande échelle). Le point est noté « à préciser ».
- **Des documents complets et cohérents** produits rapidement : la note de cadrage, la lettre, le contexte, le périmètre et la politique se référencent mutuellement.

### Les points de vigilance
- **Le budget et les délais proposés sont des hypothèses.** Faites-les confronter à des devis réels.
- **Le ton de la lettre d'engagement** doit être celui de votre dirigeant. Faites-la réécrire avec ses mots, sinon elle sonnera creux.
- **Les objectifs chiffrés de la PSSI** (délai de reprise, par exemple) doivent être validés par les métiers et confirmés par l'analyse de risques.

### Prompts utilisés

**Prompt 1 : note de cadrage**
```
Rédige la note de cadrage du projet SMSI / NIS2 de notre entreprise, à présenter
à une direction non technique. Appuie-toi sur notre fiche d'identité et notre
analyse d'assujettissement. Structure : pourquoi (obligation, clients, risque
concret décrit en termes métier), objectifs mesurables, périmètre, organisation et
temps demandé, jalons, budget en fourchettes marquées « hypothèse », risques du
projet, liste des décisions demandées à la direction.
```

**Prompt 2 : contexte, parties intéressées, périmètre**
```
À partir de notre fiche d'identité, établis : (1) les enjeux externes et internes
(ISO 27001 § 4.1) avec leur effet sur la sécurité ; (2) les parties intéressées,
leurs attentes, le caractère légal ou contractuel de ces attentes (§ 4.2) ;
(3) le périmètre du SMSI (§ 4.3) : énoncé, éléments inclus, interfaces et
dépendances, exclusions justifiées au regard de NIS2 / ReCyF.
Signale toute obligation légale que nous aurions pu oublier.
```

**Prompt 3 : politique et rôles**
```
Lis l'objectif 2 du référentiel ReCyF (version jointe) et rédige notre PSSI en
respectant son contenu minimal, ainsi que l'organisation de la sécurité : rôles,
RACI, charte du comité sécurité. Nous n'avons pas d'informaticien interne : un
infogéreur met en œuvre, un RSSI externe à temps partagé conseille et contrôle.
Veille à la séparation entre exécution et contrôle.
```

## 2.9 Check-list de fin d'étape

- [ ] La note de cadrage est présentée et les décisions de la direction sont actées (compte rendu)
- [ ] La lettre d'engagement est signée et diffusée au personnel et aux prestataires
- [ ] Le pilote est désigné et son temps alloué
- [ ] Le contexte et les parties intéressées sont documentés, avec les obligations légales identifiées
- [ ] Le périmètre est défini, les interfaces sont décrites, les exclusions justifiées (ou explicitement absentes)
- [ ] La PSSI respecte le contenu minimal de ReCyF et est approuvée par le dirigeant
- [ ] Les rôles et le RACI sont définis ; l'exécution et le contrôle sont séparés
- [ ] Le comité sécurité est créé, sa première réunion est planifiée
- [ ] Le pré-enregistrement auprès de l'ANSSI est fait ou planifié
- [ ] La formation cybersécurité des dirigeants est planifiée (art. 20 NIS2)

## Sources
- ISO/CEI 27001:2022, § 4.1 à 4.3, 5.1 à 5.3, 6.2
- Directive (UE) 2022/2555, art. 20 et 21 : eur-lex.europa.eu
- ANSSI, *ReCyF* v2.5 du 17/03/2026, objectif 2 (document de travail) : [messervices.cyber.gouv.fr](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf)
- RGPD, art. 37 (désignation d'un délégué à la protection des données)
- Code de la santé publique, art. L.1111-8-2

➡️ **Étape suivante : chapitre 3, « Recenser ses systèmes d'information et ses actifs »** (ReCyF objectif 1, ISO 27001 mesure 5.9)
