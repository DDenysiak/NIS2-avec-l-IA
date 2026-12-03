# Chapitre 0 — Faire le bilan de son entreprise et de son SI avec l'IA

> **Objectif de l'étape** : obtenir en une ou deux séances une description fiable de votre organisation et de votre système d'information (SI), ainsi qu'un premier état des lieux de la sécurité. C'est le point de départ de toute la démarche NIS2.
>
> **Livrable** : une *fiche d'identité* de l'entreprise et de son SI. Exemple : `00-entreprise/fiche-identite.md` (CIM3V).
>
> **Durée indicative** : 2 à 4 heures, réparties en deux séances avec l'IA, plus une relecture avec la direction et le prestataire informatique.

---

## 0.1 Pourquoi commencer par là ?

Vous ne pouvez ni savoir si NIS2 vous concerne, ni analyser vos risques, ni choisir vos mesures de sécurité sans savoir précisément :
- **qui vous êtes** : taille, chiffre d'affaires, secteur, liens avec d'autres sociétés. Ces éléments décident de votre assujettissement à NIS2 ;
- **ce que vous faites et pour qui** : vos activités critiques et les clients qui dépendent de vous ;
- **avec quoi vous le faites** : applications, serveurs, réseau, prestataires ;
- **où vous en êtes** : ce qui existe déjà en sécurité, et ce qui manque.

Dans une PME, ces informations sont rarement écrites au même endroit. Elles sont dans la tête du dirigeant, du comptable et du prestataire informatique. Ce bilan les rassemble.

> 🔗 **Ce que cela couvre plus tard** : ISO 27001 § 4.1 (contexte), § 4.2 (parties intéressées) et § 4.3 (périmètre), mesure 5.9 (inventaire) ; NIS2 art. 2 et 3 (champ d'application) ; atelier 1 d'EBIOS RM (cadrage et socle de sécurité).

## 0.2 Pourquoi l'IA est utile ici, et ses limites

**Ce que l'IA fait bien :**
- elle **pose les bonnes questions** dans un ordre logique, même si vous ne savez pas quoi chercher ;
- elle **propose des réponses types** (« la plupart des PME de votre secteur ont… ») parmi lesquelles vous choisissez, ce qui va beaucoup plus vite que de partir d'une page blanche ;
- elle **repère les incohérences et les conséquences** : dans notre exemple, l'IA a signalé d'emblée qu'une entreprise de 20 à 30 personnes n'était en principe pas soumise à NIS2, et a proposé des scénarios pour traiter la question ;
- elle **met en forme** une fiche structurée, réutilisable dans les étapes suivantes.

**Ce que l'IA ne fait pas :**
- elle **ne connaît pas votre réalité** : tout ce qu'elle « suppose » doit être confirmé par vous ;
- elle **peut se tromper sur la réglementation**, surtout sur des textes récents ou encore en évolution. Exigez qu'elle cite ses sources et vérifiez-les ;
- elle **ne remplace pas** l'échange avec votre direction et votre prestataire informatique.

## 0.3 ⚠️ Avant de commencer : protéger ce que vous confiez à l'IA

Un bilan de sécurité décrit **vos faiblesses**. Entre de mauvaises mains, c'est une feuille de route pour un attaquant. Avant toute séance :

1. **Utilisez un service d'IA adapté à un usage professionnel**, qui n'entraîne pas ses modèles sur vos données et dont les conditions de confidentialité sont connues. Faites valider ce choix par la direction.
2. **Ne communiquez jamais** : mots de passe, clés, adresses IP publiques, noms de domaine internes, numéros de série, identité des patients ou des clients, extraits de données réelles.
3. **Restez au niveau de détail utile** : « un NAS Synology qui sert de VPN » suffit, la version exacte du firmware et l'adresse IP n'apportent rien à ce stade.
4. **Classez le livrable** : la fiche produite est un document **confidentiel**, à stocker dans un espace à accès restreint.

> 🔗 Ce point relève lui-même de la sécurité : ISO 27001 mesures 5.12 (classification) et 5.14 (transfert d'information). Notez ce choix, il alimentera votre politique d'usage de l'IA.

## 0.4 Fixer une fois pour toutes les règles du jeu à l'IA

Les règles de ce chapitre (confidentialité, format des questions, ne rien inventer, vérifier les sources…) doivent s'appliquer **à chaque séance**, pas seulement à la première. Les répéter dans chaque conversation est fastidieux, et on finit par en oublier.

La plupart des assistants IA permettent de définir des **instructions permanentes** que l'IA lit automatiquement : « instructions de projet », « instructions personnalisées », ou un fichier d'instructions placé dans le dossier de travail. Rédigez-les une fois et faites-les valider : elles deviennent votre **charte d'usage de l'IA pour le projet**.

**Ce qu'elles doivent contenir :**
1. **Le contexte** : qui vous êtes, l'objectif (conformité NIS2), où se trouve l'état d'avancement.
2. **Les rôles** : ce que fait l'IA (elle propose, rédige, vérifie) et ce que vous faites (vous répondez, validez, décidez).
3. **Les règles de confidentialité** : ce qu'on ne lui donne jamais, ce qu'elle ne doit jamais demander.
4. **Les règles d'échange** : questions par lots, choix multiples avec une option recommandée, « à préciser » plutôt qu'une invention.
5. **Les règles de fiabilité** : sources officielles et datées, hypothèses signalées, relecture critique.
6. **Les conventions des documents** : cartouche (version, date, statut, classification), structure type, nommage.
7. **Les décisions déjà prises**, pour que l'IA ne les remette pas en cause à chaque séance.

**Exemple d'extrait (projet CIM3V)** — le fichier complet est `CLAUDE.md`, à la racine du projet :
```
## Règles de conduite des échanges
- Poser les questions par thème, 4 au maximum par lot, à choix multiples
  avec une option « (Recommandé) » et une ligne qui explique pourquoi on pose la question.
- Accepter « je ne sais pas » : noter le point « à préciser »
  et indiquer qui peut répondre.
- Ne jamais demander ni consigner : mots de passe, adresses IP publiques,
  données de patients ou de clients.
- Réglementation : vérifier en ligne sur des sources officielles et datées
  avant d'écrire ; dater l'état du droit.
- Ne rien inventer : marquer « hypothèse » tout ce qui est déduit sans confirmation.

## Déroulé de chaque étape
1. Recueillir les décisions. 2. Produire le livrable et le chapitre du guide.
3. Mettre à jour le journal. 4. Attendre la validation avant l'étape suivante.
```

> 💡 **Faites-les évoluer.** Quand vous corrigez l'IA sur un point qui reviendra, par exemple une obligation sectorielle qu'elle avait mal évaluée, ajoutez la règle aux instructions. Elles s'enrichissent ainsi de l'expérience du projet.
>
> 🔗 Ces instructions sont la première pierre d'une **politique d'usage de l'IA**, qui sera rattachée au SMSI (ISO 27001 mesures 5.10, utilisation acceptable des informations, et 5.14, transfert de l'information).

## 0.5 La méthode en 4 temps

### Temps 1 : poser le cadre
Expliquez à l'IA qui vous êtes, ce que vous cherchez et comment vous voulez travailler. Voir le prompt n° 1 (§ 0.7).

**Points clés :**
- dites que vous **n'êtes pas spécialiste** : l'IA adaptera son vocabulaire ;
- demandez des **questions à choix multiples avec une option recommandée**, c'est beaucoup plus rapide que des questions ouvertes ;
- demandez-lui de **signaler ce qui est incertain** au lieu de l'inventer.

### Temps 2 : le jeu de questions-réponses
L'IA vous pose les questions **par thème, quatre au maximum à la fois**. Le questionnaire du § 0.6 sert de référence : vous pouvez le fournir à l'IA ou la laisser le construire, puis vérifier qu'elle n'a rien oublié.

**Bonnes pratiques :**
- **« Je ne sais pas » est une bonne réponse** : l'IA doit alors noter le point « à préciser » et vous dire qui peut répondre (comptable, prestataire, constructeur…) ;
- **répondez librement si aucune option ne convient**. Dans notre exemple, à la question « quel pare-feu ? », la vraie réponse était « une box opérateur puis le pare-feu du NAS », et non l'une des options proposées ;
- **laissez l'IA vous contredire** : si une réponse a une conséquence importante (seuils NIS2, point unique de défaillance…), elle doit vous l'expliquer.

### Temps 3 : la fiche de synthèse
L'IA rédige la fiche à partir de vos réponses (prompt n° 3). Exigez :
- une **version et une date** ;
- une **section « situation de départ »** listant les faiblesses constatées sans complaisance ;
- une **liste des points à préciser**, avec pour chacun la personne qui peut répondre.

### Temps 4 : relecture et validation
1. **Faites relire la fiche par l'IA elle-même**, sous l'angle critique d'un auditeur (prompt n° 4) : incohérences, oublis, affirmations non vérifiées.
2. **Relisez-la avec le prestataire informatique**, pour la partie technique, et avec la direction, pour l'activité, les clients et les chiffres.
3. **Passez la fiche en version « validée »** et conservez l'historique des versions. C'est une première preuve documentaire.

## 0.6 Le questionnaire de référence

Chaque question est accompagnée de **la raison pour laquelle on la pose**. Elles ne sont pas toutes utiles à toutes les entreprises, et l'IA doit adapter le questionnaire à votre secteur.

### A. Identité et taille de l'entreprise (décisif pour l'assujettissement NIS2)
| # | Question | Pourquoi |
|---|---|---|
| A1 | Forme juridique, activité principale (code NAF) ? | Le secteur détermine si vous figurez dans les annexes de NIS2 |
| A2 | Nombre de salariés, **et d'associés, dirigeants ou gérants qui travaillent dans l'entreprise** ? | Seuil de 50 personnes ; les associés exerçants comptent aussi |
| A3 | Chiffre d'affaires **et** total de bilan du dernier exercice ? | Seuils de 10 M€ et 50 M€ / 43 M€ |
| A4 | L'entreprise appartient-elle à un groupe ? Détient-elle des parts d'autres sociétés, ou d'autres sociétés détiennent-elles des parts d'elle ? | Les effectifs et les montants des entreprises liées ou partenaires se cumulent |
| A5 | Êtes-vous le seul fournisseur d'un service dans votre zone ? | Cas d'assujettissement indépendant de la taille |

### B. Activité, clients et dépendances
| # | Question | Pourquoi |
|---|---|---|
| B1 | Quelles sont vos activités principales, et lesquelles ne peuvent pas s'arrêter plus de quelques heures ? | Identifier les activités critiques (les « valeurs métier » d'EBIOS RM) |
| B2 | Qui sont vos clients principaux ? Sont-ils eux-mêmes des hôpitaux, des collectivités, des industriels ou des opérateurs importants ? | Les clients soumis à NIS2 vous imposeront des exigences par contrat |
| B3 | Avez-vous des engagements contractuels de disponibilité ou de délai ? | Exigences de continuité |
| B4 | Quelles données traitez-vous (santé, données bancaires, secrets industriels, données personnelles) et en quel volume ? | Sensibilité, RGPD, réglementations sectorielles (HDS…) |

### C. Organisation et personnes
| # | Question | Pourquoi |
|---|---|---|
| C1 | Qui dirige l'entreprise et qui prend les décisions sur l'informatique ? | NIS2 engage la responsabilité de la direction (art. 20) |
| C2 | Y a-t-il une personne en charge de l'informatique ? De la sécurité ? À quel pourcentage de son temps ? | Ressources disponibles, rôles à créer |
| C3 | Combien de personnes par métier, et lesquelles utilisent des accès sensibles (administrateurs, accès aux données) ? | Comptes à privilèges, sensibilisation ciblée |
| C4 | Le télétravail ou l'accès à distance existe-t-il ? Pour qui ? | Surface d'attaque des accès distants |

### D. Sites et locaux
| # | Question | Pourquoi |
|---|---|---|
| D1 | Combien de sites, et que trouve-t-on sur chacun ? | Périmètre, liaisons inter-sites |
| D2 | Où se trouvent les serveurs ? Le local est-il fermé, climatisé, protégé par un onduleur ? | Sécurité physique et environnementale |
| D3 | Vidéosurveillance, contrôle d'accès, alarme ? | Sécurité physique ; ces systèmes sont aussi des équipements du SI |

### E. Applications et services
| # | Question | Pourquoi |
|---|---|---|
| E1 | Quels logiciels métier sont indispensables à l'activité ? Qui les édite ? Où sont-ils installés (chez vous ou dans le cloud) ? | Cartographie applicative |
| E2 | Messagerie, bureautique, stockage de fichiers : quelles solutions ? | Services transverses souvent externalisés |
| E3 | Quels services cloud ou SaaS utilisez-vous ? | Dépendances externes, localisation des données |
| E4 | Avez-vous des équipements spécifiques au métier (machines, dispositifs médicaux, automates) reliés au réseau ? | Équipements souvent difficiles à mettre à jour et maintenus à distance par le fabricant |

### F. Infrastructure et réseau
| # | Question | Pourquoi |
|---|---|---|
| F1 | Quels serveurs (physiques, virtuels) et quels rôles ? | Inventaire, points uniques de défaillance |
| F2 | Comment est géré l'accès à Internet (box, routeur, pare-feu) ? Qu'est-ce qui est accessible depuis Internet ? | Exposition |
| F3 | Le réseau est-il séparé en zones (postes, serveurs, Wi-Fi, invités, équipements métier) ? Le trafic entre zones est-il filtré ? | Segmentation, propagation d'une attaque |
| F4 | Combien de postes de travail, sous quels systèmes ? Sont-ils mis à jour automatiquement ? | Gestion des correctifs |
| F5 | Existe-t-il un inventaire du matériel et des logiciels ? | Inventaire (base de toute la démarche) |

### G. Identités et accès
| # | Question | Pourquoi |
|---|---|---|
| G1 | Les utilisateurs ont-ils des comptes nominatifs ? Un annuaire centralisé ? | Traçabilité, gestion des arrivées et des départs |
| G2 | Qui détient les comptes administrateurs ? Sont-ils partagés ? | Comptes à privilèges : une cible prioritaire des attaquants |
| G3 | L'authentification multifacteur est-elle utilisée (messagerie, VPN, administration) ? | Mesure explicitement citée par NIS2 (art. 21.2.j) |
| G4 | Que se passe-t-il quand un salarié quitte l'entreprise ? | Révocation des accès |

### H. Sauvegardes et continuité
| # | Question | Pourquoi |
|---|---|---|
| H1 | Que sauvegardez-vous, à quelle fréquence, et où ? | Capacité à se relever d'un rançongiciel |
| H2 | Existe-t-il une copie hors site, ou déconnectée du réseau ? | Les rançongiciels chiffrent aussi les sauvegardes accessibles |
| H3 | Quand avez-vous testé une restauration pour la dernière fois ? | Une sauvegarde non testée n'est pas une sauvegarde |
| H4 | Si le serveur principal tombe, combien de temps faut-il pour reprendre l'activité ? | Continuité (art. 21.2.c) |

### I. Prestataires et fournisseurs
| # | Question | Pourquoi |
|---|---|---|
| I1 | Quels prestataires interviennent sur votre informatique ou vos équipements ? | Chaîne d'approvisionnement (art. 21.2.d) |
| I2 | Comment accèdent-ils à distance ? Avec quels comptes ? | Les accès des prestataires sont un vecteur d'attaque fréquent |
| I3 | Les contrats contiennent-ils des clauses de sécurité, de confidentialité, de notification d'incident ? | Exigences contractuelles |

### J. Sécurité existante et historique
| # | Question | Pourquoi |
|---|---|---|
| J1 | Existe-t-il des documents de sécurité (charte, politique, procédures) ? À jour ? Diffusés ? | Socle documentaire existant |
| J2 | Antivirus ou EDR, filtrage de la messagerie, journaux ? | Mesures techniques en place |
| J3 | Les salariés ont-ils été sensibilisés à la sécurité ? Quand ? | Formation (art. 21.2.g) |
| J4 | Avez-vous déjà subi un incident (hameçonnage, virus, panne majeure, vol) ? Comment l'avez-vous traité ? | Retour d'expérience, maturité de la gestion des incidents |
| J5 | Avez-vous des obligations ou des certifications existantes (RGPD, HDS, ISO, assurance cyber) ? | Ce qui est déjà acquis, et ce qu'exige votre assureur |

## 0.7 Les prompts utilisés

Les prompts ci-dessous sont **génériques** : remplacez les éléments entre crochets. Ils ont servi, sous une forme proche, à produire la fiche de CIM3V.

### Prompt n° 1 : poser le cadre
```
Je travaille dans [type d'entreprise, secteur, taille approximative] et je suis
chargé(e) de préparer la conformité de l'entreprise à la directive NIS2. Je ne suis
pas spécialiste de la sécurité informatique.

Aide-moi à faire un bilan de notre organisation et de notre système d'information,
qui servira de base à la démarche. Règles du jeu :
- pose-moi tes questions par thème, 4 au maximum à la fois ;
- propose pour chacune des réponses à choix multiples avec une option recommandée,
  et explique en une ligne pourquoi tu poses la question ;
- si une de mes réponses a une conséquence importante (réglementation, risque
  majeur), dis-le-moi immédiatement ;
- n'invente rien : ce que je ne sais pas, note-le « à préciser » et indique qui
  pourrait répondre ;
- je ne te donnerai ni mots de passe, ni adresses IP, ni données de clients :
  ne me les demande pas.
```

### Prompt n° 2 : relancer sur un thème
```
Passons au thème [identités et accès / sauvegardes / prestataires…].
Pose-moi les questions utiles pour une entreprise comme la nôtre, compte tenu de
ce que je t'ai déjà dit.
```

### Prompt n° 3 : produire la fiche
```
À partir de nos échanges, rédige la fiche d'identité de l'entreprise et de son SI,
en Markdown, avec : identité juridique et économique (avec les chiffres utiles aux
seuils NIS2), activité et clients, organisation, sites, applications, infrastructure,
prestataires, données traitées, situation de départ en sécurité (faiblesses
constatées, sans complaisance), points à préciser avec la personne qui peut répondre.
Indique une version et une date. Marque comme « hypothèse » tout ce que tu as déduit
sans que je l'aie confirmé.
```

### Prompt n° 4 : relecture critique
```
Relis cette fiche comme le ferait un auditeur ISO 27001 :
- quelles incohérences ou contradictions vois-tu ?
- quelles informations importantes manquent pour évaluer l'assujettissement NIS2
  et analyser les risques ?
- quelles affirmations, notamment réglementaires, devraient être vérifiées sur une
  source officielle ?
```

## 0.8 Retour d'expérience sur l'exemple CIM3V

Ce que la séance réelle a montré :
- **L'IA a remis en question l'hypothèse de départ.** Avec 20 à 30 salariés, l'entreprise n'était a priori pas soumise. Ce constat a conduit à vérifier les critères financiers (chiffre d'affaires et bilan supérieurs à 10 M€, ce qui est crédible en imagerie médicale avec des équipements lourds) et à compter les associés exerçants dans l'effectif.
- **Les options proposées ne correspondaient pas toujours à la réalité.** Pour le pare-feu et l'annuaire, la vraie réponse (« box opérateur et pare-feu du NAS », « annuaire hébergé sur le NAS ») était différente des propositions. Il faut toujours répondre avec sa propre situation.
- **Le bilan a fait apparaître une faiblesse majeure dès le départ.** Le NAS concentre l'annuaire, le VPN, le pare-feu, les fichiers et les sauvegardes. On repère ainsi un point unique de défaillance avant même l'analyse de risques.
- **L'IA a apporté des précisions utiles.** Exemple : conserver les données de ses propres patients sur site n'impose pas la certification HDS, mais leur hébergement externalisé, si.
- **Le format questions à choix multiples a été très efficace** : une vingtaine de décisions ont été prises en moins d'une heure.

## 0.9 Check-list de fin d'étape

- [ ] Le service d'IA utilisé a été validé par la direction (confidentialité)
- [ ] Les instructions permanentes de l'IA (règles du jeu) sont rédigées et validées
- [ ] Les dix thèmes du questionnaire (A à J) ont été couverts
- [ ] Les chiffres d'effectif, de chiffre d'affaires et de bilan sont confirmés par la comptabilité
- [ ] La fiche contient une « situation de départ » honnête
- [ ] Les points « à préciser » ont chacun une personne désignée pour y répondre
- [ ] La fiche a été relue par le prestataire informatique et par la direction
- [ ] La fiche est versionnée, datée, classée confidentielle et stockée en accès restreint

➡️ **Étape suivante : chapitre 1, « Suis-je concerné par NIS2 ? »**
