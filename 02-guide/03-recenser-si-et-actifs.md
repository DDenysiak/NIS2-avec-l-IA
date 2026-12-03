# Chapitre 3 — Recenser ses activités, ses systèmes d'information et son écosystème

> **Objectif de l'étape** : savoir précisément **ce que vous devez protéger** (activités, SI, équipements, logiciels) et **avec qui vous êtes connecté** (prestataires, interconnexions). C'est la base de l'analyse de risques et de toute la conformité NIS2.
>
> **Livrables** (exemples CIM3V) :
> - Recensement des activités et des SI : `01-smsi/06-recensement-activites-si.md`
> - Cartographie de l'écosystème et des SI : `01-smsi/07-cartographie.md`
> - Script de collecte des versions : `01-smsi/outils/collecte-inventaire.sh`
>
> **Durée indicative** : 2 à 3 jours, dont une demi-journée avec l'infogéreur.
>
> **Prérequis** : la fiche d'identité (chapitre 0) et le périmètre (chapitre 2).

---

## 3.1 Ce que demande ReCyF

Trois objectifs de ReCyF portent sur le recensement :

| Objectif | Ce qu'il faut produire | Pourquoi |
|---|---|---|
| **1** — Recensement des SI | La liste de **toutes** vos activités et services, avec pour chacun **un responsable** et **les SI qui le supportent**. Validée et revue **chaque année** | Savoir ce qui est soumis aux objectifs de sécurité |
| **3.A** — Cartographie de l'écosystème | La liste des **prestataires et fournisseurs informatiques**, des **interconnexions** et **un point de contact** pour chacun | Maîtriser la chaîne d'approvisionnement, savoir qui appeler pendant un incident |
| **5.A** — Cartographie des SI | Une cartographie assez détaillée pour **savoir si un bulletin d'alerte vous concerne** et **identifier rapidement ce qu'un incident a touché** | Réagir vite, gérer les vulnérabilités |

> 🔗 ISO 27001:2022 mesures 5.9 (inventaire des informations et des actifs), 5.12 (classification), 5.19 et 5.22 (fournisseurs) ; NIS2 art. 21.2.d, e et i ; EBIOS RM atelier 1 (valeurs métier et biens supports).

### ⚠️ Deux règles de ReCyF souvent mal comprises
1. **Un SI externalisé reste le vôtre.** Si votre messagerie est dans le cloud ou si vos sauvegardes sont chez un hébergeur, ces SI restent sous **votre** responsabilité au sens de NIS2. Seuls les SI réellement exploités par d'autres sous leur propre responsabilité (le SI d'un client, les téléservices de l'État) sont des « SI tiers ».
2. **Exclure un SI est très encadré.** Un SI ne peut échapper aux objectifs de sécurité que s'il n'est exposé à **aucun** risque d'interruption (même **indirecte**) des activités, de divulgation ou d'altération d'informations, et si cela est justifié par écrit. **Le fait d'avoir déjà sécurisé un SI ne justifie pas son exclusion.** Dans une PME où tout est sur le même réseau, presque rien ne peut être exclu.

## 3.2 La méthode : l'IA fait le premier jet, vous corrigez

### Ne pas tout redécrire
À ce stade, vous avez déjà décrit votre entreprise au chapitre 0 et défini le périmètre au chapitre 2. **L'IA dispose de presque tout ce qu'il faut.** Ne lui demandez pas de vous interroger à nouveau : demandez-lui de **produire directement un premier jet** du recensement et de la cartographie, en marquant clairement :
- ce qu'elle a **déduit** sans confirmation (*hypothèse*) ;
- ce qui **manque** (*à préciser*), avec la personne qui peut répondre.

Votre travail consiste alors à **relire et corriger**, ce qui est beaucoup plus rapide que de remplir des tableaux vides.

> 💡 **Retour d'expérience CIM3V.** Au début de cette étape, l'IA a commencé par poser des questions de forme : quelles vues, quel outil, quel niveau de détail. Le pilote l'a recadrée : *« Attends-tu que je te décrive un SI ? »* L'IA a alors produit directement le recensement à partir des livrables existants, en choisissant elle-même des options par défaut, qu'elle a annoncées et qui restent révisables. **C'est à l'IA de proposer, à vous de valider.** Ajoutez cette règle à vos instructions permanentes (chapitre 0, § 0.4).

### Les quatre temps de l'étape
1. **Premier jet par l'IA** (prompt n° 1) : activités, SI, besoins de sécurité, écosystème, schéma d'infrastructure, inventaire des ressources.
2. **Relecture par le pilote** : corriger les responsables, les cotations, les hypothèses.
3. **Collecte technique** des versions et des détails, **en local**, avec un script ou les interfaces d'administration (§ 3.5).
4. **Validation** par l'infogéreur (exactitude technique), puis par le comité sécurité (liste des activités et des SI, exclusions).

## 3.3 Les activités et leurs besoins de sécurité

Pour chaque activité, notez :
- **un responsable**, une personne qui décide pour cette activité, pas forcément un informaticien ;
- **les SI qui la supportent** ;
- **ses besoins de sécurité**, cotés de 1 à 4 sur quatre critères : **D**isponibilité (combien de temps peut-on s'en passer ?), **I**ntégrité (une erreur est-elle grave ?), **C**onfidentialité (qui peut voir ?), **T**raçabilité (faut-il savoir qui a fait quoi ?).

> 💡 **Faites coter les besoins par les métiers, pas par l'informatique.** C'est le radiologue qui sait qu'une image altérée peut conduire à un mauvais diagnostic (intégrité 4), et la secrétaire qui sait combien de temps l'accueil peut fonctionner sur papier (disponibilité). L'IA propose une cotation, et les responsables d'activité la corrigent.

Cette cotation prépare directement l'**atelier 1 d'EBIOS RM** (les « valeurs métier » et leurs besoins de sécurité).

## 3.4 L'écosystème et l'infrastructure

### L'écosystème
Deux listes : les **prestataires** (qui intervient, comment il accède, ce que dit son contrat, qui contacter) et les **interconnexions** (tous les liens entre votre SI et l'extérieur, dans quel sens, avec quelle authentification).

> ⚠️ **Piège : oublier les accès « invisibles ».** Les boîtiers de télémaintenance installés par les fabricants d'équipements (machines, dispositifs médicaux, ascenseurs, climatisation…), l'accès permanent de l'infogéreur, les outils de prise en main à distance : ce sont souvent les points d'entrée des attaquants. Demandez explicitement à l'IA de les rechercher.

> ⚠️ **Piège : recenser les outils sans recenser leurs usages réels.** Un outil prévu pour un usage sert souvent à autre chose. Dans l'exemple CIM3V, la messagerie Microsoft 365 est prévue pour les échanges internes. Il est pourtant courant, dans ce type de structure, que des salariés s'en servent pour envoyer des documents de patients vers les messageries personnelles de ces derniers (Gmail ou autres). Rien ne l'établit : c'est une **hypothèse**, à noter comme telle et à vérifier par des entretiens ou par l'analyse des flux sortants de la messagerie. Ne la transformez pas en constat sans preuve, mais ne l'ignorez pas non plus. Demandez aux utilisateurs **comment ils font réellement** (« comment envoyez-vous un compte rendu urgent à un médecin ? ») et rattachez chaque activité aux SI qu'elle utilise **de fait**.

### Le schéma d'infrastructure
Un schéma simple vaut mieux qu'un schéma exhaustif. Il doit montrer :
- les **zones** (réseau des postes, des serveurs, des équipements métier, Wi-Fi, vidéo…) ;
- les **points d'entrée** depuis Internet ;
- les **équipements qui concentrent les fonctions critiques**.

L'IA peut dessiner ce schéma en texte (format Mermaid), lisible et modifiable sans logiciel de dessin. Dans l'exemple CIM3V, le schéma met immédiatement en évidence le rôle central du NAS, par lequel passent tous les flux entrants et qui porte aussi les sauvegardes.

### L'inventaire des ressources
Le bon niveau de détail est celui qui permet de répondre à la question : **« Un bulletin d'alerte vient de paraître sur tel produit, sommes-nous concernés ? »** Il faut donc le **produit** et sa **version**. Les adresses IP et les numéros de série ne sont pas nécessaires pour cela.

## 3.5 ⚠️ Confidentialité : l'IA écrit l'outil, elle ne voit pas les données

Un inventaire complet (adresses, versions, comptes) est **une carte au trésor pour un attaquant**. La bonne pratique :

1. **Demandez à l'IA d'écrire un script de collecte** qui relève les produits et les versions sur vos serveurs (exemple : `collecte-inventaire.sh` pour un hyperviseur Proxmox). Le script doit être **en lecture seule** et **exclure** adresses IP, adresses MAC, numéros de série et identifiants.
2. **Faites relire le script** par votre infogéreur avant de l'exécuter. Ne lancez jamais en administrateur un script que personne n'a compris.
3. **Exécutez-le en local.** Le résultat reste chez vous.
4. **Relisez le résultat** avant d'en partager tout ou partie avec l'IA, pour qu'elle complète l'inventaire.
5. **Conservez l'inventaire détaillé** dans un outil à accès restreint. Pour une PME, GLPI, un logiciel libre de gestion de parc très répandu, est un bon choix. À défaut, un tableur protégé fait l'affaire.

> 📌 **PME sous les seuils** : un simple tableur avec activités, SI, prestataires et versions des équipements exposés à Internet constitue déjà un énorme progrès, et c'est ce que vos clients vous demanderont en premier.

## 3.6 Comment l'IA a été utilisée dans cette étape

### Ce qui a fonctionné
- **La lecture préalable du référentiel.** Avant de rédiger, l'IA a lu les objectifs 1, 3 et 5 de ReCyF. Elle a ainsi repéré que l'étape devait couvrir trois exigences (et non une seule) et que l'exclusion d'un SI est très encadrée.
- **Le premier jet à partir des livrables existants** : 11 activités, 17 SI classés (métier, infrastructure, externalisés, tiers), 10 prestataires, 13 interconnexions, 15 ressources, un schéma, avec les hypothèses et les manques signalés.
- **Le raisonnement sur les exclusions** : l'IA a examiné l'exclusion de la vidéosurveillance, puis l'a écartée en expliquant pourquoi (données personnelles, réseau et NAS partagés avec les SI critiques).
- **Les constats immédiats** : aucun point de contact prestataire, aucun contrat avec clauses de sécurité, télémaintenance directe dans le réseau des modalités, et surtout l'impossibilité actuelle de savoir si l'on est concerné par un bulletin d'alerte.
- **Le script de collecte**, écrit par l'IA et exécuté en local, qui évite de lui transmettre des données sensibles.
- **Le relevé automatique a corrigé le premier jet.** Les services tournaient dans des conteneurs LXC et non dans des VM, ce qui affaiblit le cloisonnement. Surtout, le relevé a révélé **un service que personne n'avait déclaré** : une photothèque personnelle installée sur le même hôte que le PACS. C'est un cas typique d'informatique « fantôme ». À partir du relevé brut, l'IA a rattaché chaque ressource à son rôle dans l'entreprise, puis signalé les écarts (`01-smsi/outils/inventaire-cim3v-20261203.md`). Le relevé montre la réalité, pas ce que l'on croit savoir.

### Les points de vigilance
- **L'IA a d'abord posé des questions inutiles** (voir l'encadré au § 3.2). Recadrez-la si elle vous fait redécrire ce qu'elle sait déjà.
- **Les responsables et les cotations proposés sont des hypothèses.** Ils doivent être validés par les personnes concernées.
- **Le schéma reflète ce que vous avez déclaré**, pas forcément la réalité : faites-le vérifier par l'infogéreur. Les écarts entre le schéma et la réalité sont fréquents… et instructifs.

### Prompts utilisés

**Prompt 1 : premier jet du recensement**
```
À partir de notre fiche d'identité et de notre document de périmètre, produis
directement — sans me réinterroger — un premier jet :
1. de la liste de toutes nos activités et services (ReCyF objectif 1), avec un
   responsable proposé, les SI qui les supportent et une cotation D/I/C/T de 1 à 4 ;
2. de la liste de nos SI, classés en SI métier, SI d'infrastructure, SI externalisés
   (qui restent sous notre responsabilité) et SI tiers ;
3. de l'analyse des exclusions possibles, avec leur justification au regard des
   trois risques de l'objectif 1 ;
4. de la cartographie de l'écosystème (ReCyF 3.A) : prestataires, interconnexions,
   points de contact ;
5. d'un schéma d'infrastructure logique en Mermaid ;
6. d'un inventaire des ressources (produit, version, rôle, exposition à Internet,
   criticité), sans adresses IP ni numéros de série.
Choisis toi-même le format et le niveau de détail adaptés, et annonce tes choix.
Marque « hypothèse » ce que tu déduis et « à préciser » ce qui manque, avec la
personne qui peut répondre. Termine par les constats importants.
```

**Prompt 2 : script de collecte**
```
Écris un script en lecture seule, pour [Proxmox / Windows / Linux / NAS], qui relève
les produits et les versions installés (système, VM, conteneurs, logiciels) et
produit un fichier Markdown. Il ne doit collecter ni adresses IP, ni adresses MAC,
ni numéros de série, ni identifiants. Commente-le pour qu'un prestataire puisse le
relire avant exécution.
```

**Prompt 3 : relecture critique**
```
Relis ce recensement et cette cartographie comme un auditeur NIS2 : manque-t-il
des activités, des SI, des prestataires ou des interconnexions habituels pour une
entreprise de notre secteur ? Les exclusions sont-elles justifiées ? Le niveau de
détail permet-il de répondre à un bulletin d'alerte ?
```

## 3.7 Check-list de fin d'étape

- [ ] Toutes les activités et tous les services sont listés, y compris ceux hors du cœur de métier
- [ ] Chaque activité a un responsable validé
- [ ] Les besoins D/I/C/T sont cotés et validés par les responsables d'activité
- [ ] Les SI sont classés (métier, infrastructure, externalisés, tiers)
- [ ] Les exclusions éventuelles sont justifiées au regard des trois risques, ou leur absence est explicite
- [ ] Les prestataires sont listés, avec leur mode d'accès et **un point de contact**
- [ ] Les interconnexions sont listées, y compris les télémaintenances
- [ ] Un schéma d'infrastructure existe et a été vérifié par l'infogéreur
- [ ] Les produits et les versions sont relevés, et l'inventaire détaillé est stocké en accès restreint
- [ ] La liste est validée par le comité sécurité, et sa revue annuelle est planifiée

## Sources
- ANSSI, *ReCyF* v2.5 du 17/03/2026, objectifs 1, 3 et 5 (document de travail) : [messervices.cyber.gouv.fr](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf)
- ANSSI, *Cartographie du système d'information — guide d'élaboration en 5 étapes* : cyber.gouv.fr
- ANSSI, *EBIOS Risk Manager — la méthode* (atelier 1) : cyber.gouv.fr
- ISO/CEI 27001:2022, mesures 5.9, 5.12, 5.19, 5.22

➡️ **Étape suivante : chapitre 4, « Analyser ses risques avec EBIOS RM simplifiée »**
