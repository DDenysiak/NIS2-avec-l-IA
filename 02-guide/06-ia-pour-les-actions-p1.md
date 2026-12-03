# Chapitre 6 — Utiliser l'IA pour réaliser les actions prioritaires

> **Objectif de l'étape** : savoir, pour chaque action prioritaire (P1) du plan de traitement, **ce que l'IA peut faire pour vous, comment le lui demander, ce qu'il ne faut pas lui confier, et quand faire appel à un professionnel**.
>
> **Prérequis** : le plan de traitement validé par la direction (chapitre 5), et l'exemple CIM3V : `01-smsi/11-plan-de-traitement.md`.

---

## 6.1 Ce que l'IA fait bien, ce qu'elle ne doit pas faire

Tout au long de ce guide, l'IA a été utile pour **poser les bonnes questions, produire des premiers jets, lire des référentiels, vérifier la cohérence et expliquer**. Pour la mise en œuvre, la frontière devient plus nette :

| L'IA est utile pour… | L'IA ne doit pas… |
|---|---|
| Rédiger : procédures, chartes, politiques, supports de sensibilisation, courriers aux prestataires | **Décider** : priorités, budget, acceptation des risques, sanctions |
| Expliquer une technologie, comparer des solutions, préparer un cahier des charges | **Agir seule sur vos systèmes de production**, par exemple un agent IA disposant de droits d'administration |
| Proposer une configuration ou un script **à faire relire et tester** | **Connaître vos secrets** : mots de passe, clés, codes MFA, configurations complètes |
| Préparer une réunion, un compte rendu, un exercice | **Remplacer l'expertise** quand une erreur coûte cher : configuration d'un pare-feu, réponse à une attaque en cours |
| Vérifier qu'un document respecte un référentiel | **Garantir** qu'une configuration est sûre : elle peut se tromper sur un produit ou une version |

> ⚠️ **Règle d'or pour les actions techniques** : l'IA **propose**, un professionnel **relit**, on **teste hors production**, puis on **déploie** en gardant une possibilité de retour arrière. Une configuration proposée par l'IA et appliquée telle quelle sur un pare-feu ou un annuaire peut couper l'activité, ou ouvrir une brèche.

## 6.2 Préconisations action par action

Les prompts ci-dessous sont génériques. Remplacez les éléments entre crochets et joignez les livrables utiles (fiche d'identité, plan de traitement…), **sans secrets ni données personnelles**.

### A. Gouvernance et pilotage

#### PT-01 · PT-02 · PT-04 — Valider les documents, installer le comité, suivre le plan
- **L'IA peut** préparer l'ordre du jour et le support du premier comité sécurité, résumer chaque document en une page pour la direction, rédiger le compte rendu à partir de vos notes et mettre à jour le tableau de suivi du plan.
- **Prompt**
  ```
  Prépare le premier comité sécurité de [entreprise] : ordre du jour d'1 h 30,
  une page de synthèse par document à valider (périmètre, PSSI, analyse de risques,
  plan de traitement), et la liste des décisions à obtenir du dirigeant, formulées
  pour qu'il puisse répondre oui ou non.
  ```
- **Vigilance** : les décisions et leur formulation dans le compte rendu engagent la direction. Faites relire le compte rendu par le président avant diffusion.

#### PT-32 — Se pré-enregistrer auprès de l'ANSSI
- **L'IA peut** lister les informations à rassembler avant de remplir le formulaire et vérifier l'état actuel du service en ligne.
- **Vigilance** : remplissez le formulaire vous-même sur le **site officiel** (cyber.gouv.fr, MesServicesCyber). Ne transmettez pas à l'IA vos identifiants ni vos adresses IP publiques.

### B. Documents et personnes

#### PT-07 — Charte d'usage et règles de messagerie
- **L'IA peut** rédiger une charte claire et courte, adaptée à vos métiers, avec un résumé d'une page à afficher. Elle peut aussi proposer les clauses de confidentialité pour les contrats de travail et préparer un court questionnaire anonyme pour vérifier les usages réels (l'hypothèse C6 dans l'exemple CIM3V).
- **Prompt**
  ```
  Rédige la charte d'usage du système d'information d'un centre d'imagerie de
  30 personnes : règles simples, exemples concrets par métier (accueil, manipulateurs,
  radiologues, administratif), règles de messagerie (aucune donnée de santé par la
  messagerie interne ; patients : portail ; professionnels : MSSanté), supports
  amovibles, bureau propre, signalement des incidents, sanctions. Ajoute un résumé
  d'une page. Ton : bienveillant, pas juridique.
  ```
- **Vigilance** : pour être **opposable**, la charte doit être annexée au règlement intérieur, ce qui suppose une procédure précise (consultation du CSE s'il existe, dépôt, affichage). **Faites valider par un juriste en droit social.**

#### PT-08 — Sensibilisation et formation de la direction
- **L'IA peut** créer des supports adaptés à chaque métier, des **quiz**, des exemples de courriels d'hameçonnage réalistes **pour la formation**, et un programme annuel. Elle peut aussi préparer une session de 45 minutes pour les dirigeants sur leurs responsabilités NIS2.
- **Prompt**
  ```
  Conçois un programme de sensibilisation annuel pour [entreprise, métiers] :
  4 sessions de 30 minutes (hameçonnage, mots de passe et MFA, données de santé et
  messagerie, signaler un incident), un quiz de 10 questions par session, et une
  session spécifique de 45 minutes pour la direction sur les obligations NIS2
  (art. 20). Utilise des exemples tirés de notre activité.
  ```
- **Vigilance** : une **campagne d'hameçonnage simulé** se prépare avec la direction et dans le respect du droit du travail : information préalable, absence de sanction, données anonymisées. La formation des dirigeants gagne à être assurée par un intervenant extérieur, plus crédible auprès d'eux.

#### PT-31 — Contre-appel avant tout changement de RIB
- **L'IA peut** rédiger la procédure en une page et un modèle de message de réponse aux demandes de changement.
- **Vigilance** : aucune, c'est l'exemple type de l'action rapide et peu coûteuse que l'IA accélère.

### C. Écosystème

#### PT-05 — Points de contact des prestataires
- **L'IA peut** rédiger le courrier type demandant à chaque prestataire ses contacts sécurité (y compris en cas d'incident, de nuit et le week-end) et ses propres engagements. Elle peut aussi préparer un **questionnaire de sécurité fournisseur** court, qui servira pour l'action PT-06.
- **Prompt**
  ```
  Rédige un courrier à nos prestataires informatiques [liste] leur demandant :
  un contact sécurité joignable 24 h/24, leur procédure de notification d'incident,
  et leur mode d'accès à notre SI. Joins un questionnaire de 10 questions adapté
  à une PME, en expliquant que nous sommes soumis à NIS2.
  ```

### D. Actions techniques

Pour toutes ces actions, l'IA aide à **comprendre, préparer et vérifier**. La mise en œuvre relève de votre **infogéreur**, contrôlé par votre **RSSI** ou un **prestataire spécialisé**.

#### PT-16 — MFA, bastion d'accès, fin des postes personnels
- **L'IA peut**
  - expliquer les options (MFA par application, clé physique, SMS à éviter) et leurs limites ;
  - **comparer** des solutions de bastion et rédiger un **cahier des charges** ;
  - proposer une configuration de démonstration (par exemple Apache Guacamole avec MFA) **pour un environnement de test** ;
  - rédiger la **note aux radiologues** expliquant le changement et le mode d'emploi.
- **Prompt**
  ```
  Nous devons mettre en place la MFA sur nos accès distants [VPN / bastion],
  sur [Microsoft 365] et sur l'administration, et remplacer l'usage
  d'ordinateurs personnels par un bastion web. Propose : les options possibles avec
  leurs avantages et inconvénients pour une PME, un plan de déploiement en étapes
  (pilote, généralisation, retour arrière), la liste des points à vérifier avec notre
  infogéreur, et un mode d'emploi d'une page pour les utilisateurs.
  ```
- **Vigilance** : prévoyez les **comptes de secours** et la procédure en cas de perte du second facteur, sinon vous risquez de bloquer tout le monde un dimanche soir. Faites valider l'architecture par un professionnel.

#### PT-18 · PT-20 — Comptes nominatifs, administration, secrets par défaut
- **L'IA peut** établir la **liste des équipements dont il faut changer les mots de passe par défaut** à partir de votre inventaire, rédiger la politique de mots de passe en suivant les recommandations de l'ANSSI, comparer des coffres-forts de mots de passe et produire un **script de contrôle en lecture seule** listant les comptes administrateurs (sur le modèle du script d'inventaire du chapitre 3).
- **Vigilance** : **ne communiquez jamais de mots de passe à l'IA**, même anciens. Le retrait d'un compte d'administration partagé doit être planifié avec l'infogéreur : une erreur peut faire perdre l'accès à un équipement.

#### PT-11 — Mises à jour et veille
- **L'IA peut** rédiger la **procédure de mise à jour** (fréquence, test, sauvegarde préalable, retour arrière), **analyser un bulletin du CERT-FR** au regard de votre inventaire (« sommes-nous concernés ? ») et expliquer comment épingler les versions des conteneurs.
- **Prompt**
  ```
  Voici un bulletin d'alerte [copier le texte] et notre inventaire (produits et
  versions, sans adresses). Sommes-nous concernés ? Si oui : quelles ressources,
  quelle urgence, quelles mesures d'atténuation en attendant le correctif ?
  ```
- **Vigilance** : l'IA peut se tromper sur les versions affectées. **Vérifiez toujours sur le bulletin officiel** et sur le site de l'éditeur.

#### PT-23 — Sauvegarde déconnectée et tests de restauration
- **L'IA peut** expliquer la règle **3-2-1-1-0** (3 copies, 2 supports, 1 hors site, 1 hors ligne ou immuable, 0 erreur à la restauration), comparer les solutions adaptées à votre infrastructure et rédiger la **procédure de sauvegarde** ainsi que le **protocole de test de restauration**, avec sa fiche de compte rendu.
- **Prompt**
  ```
  Notre infrastructure : [hyperviseur, NAS, applications, volume de données].
  Propose une stratégie de sauvegarde résistante aux rançongiciels (au moins une copie
  hors ligne ou immuable, hors du NAS de production), un protocole de test de
  restauration trimestriel avec critères de réussite, et une fiche de compte rendu
  de test.
  ```
- **Vigilance** : la seule preuve qu'une sauvegarde fonctionne est une **restauration réussie et documentée**. Ne vous contentez pas d'un voyant vert.

#### PT-30 — Informatique fantôme
- **L'IA peut** rédiger la règle « aucune installation sans validation » et le circuit de demande. Elle peut aussi analyser un relevé d'inventaire pour **repérer les services non référencés**, comme elle l'a fait au chapitre 3 avec la photothèque découverte sur l'hyperviseur.

### E. Incidents

#### PT-21 — Procédure de gestion des incidents et notifications
- **L'IA peut**
  - rédiger la **procédure** : qui signale, qui qualifie, qui décide ;
  - établir le **tableau des notifications** (ANSSI, autorités sanitaires, CNIL), avec leurs délais et les informations à fournir ;
  - écrire la **fiche réflexe rançongiciel** d'une page, à imprimer ;
  - préparer des **modèles de notification** à compléter.
- **Prompt**
  ```
  Rédige notre procédure de gestion des incidents de sécurité pour une entité
  importante NIS2 du secteur santé : signalement interne, qualification, décision,
  notifications (ANSSI : alerte 24 h, notification 72 h, rapport 1 mois ; autorités
  sanitaires ; CNIL 72 h si données personnelles), conservation des preuves.
  Ajoute une fiche réflexe « rançongiciel » d'une page à imprimer, et vérifie les
  délais et les canaux de notification sur les sites officiels.
  ```
- **Vigilance** :
  - **Pendant un incident réel, l'IA n'est pas un intervenant.** Appelez votre prestataire, votre RSSI et les dispositifs publics d'assistance (voir § 6.4).
  - N'envoyez pas à une IA en ligne des journaux ou des fichiers issus d'un système compromis : ils peuvent contenir des données personnelles ou des éléments utiles à l'attaquant.
  - La **fiche réflexe doit exister sur papier**, puisque le SI sera peut-être indisponible.

## 6.3 Un garde-fou pour chaque production de l'IA

Avant d'utiliser un document ou une configuration produits par l'IA, posez-vous cinq questions :

| Question | Si la réponse est non… |
|---|---|
| Ai-je relu et compris ce qui est proposé ? | Demandez à l'IA de l'expliquer, ou à un professionnel |
| Les références (articles de loi, délais, versions) sont-elles vérifiées sur une source officielle ? | Vérifiez avant de diffuser |
| Le document correspond-il à **notre** réalité, et non à une entreprise type ? | Adaptez |
| Une personne compétente l'a-t-elle validé (direction, juriste, infogéreur, RSSI) ? | Ne le diffusez pas encore |
| Pour une action technique : est-ce testé hors production, avec un retour arrière possible ? | Ne déployez pas |

## 6.4 L'IA ne remplace pas un accompagnement

Ce guide montre que l'IA permet à un non-spécialiste d'avancer vite et loin : bilan, cadrage, analyse de risques, conformité, plan d'action. Il montre aussi ses limites. **L'IA ne voit pas votre réseau, ne connaît que ce que vous lui dites, peut se tromper avec assurance, et n'engage pas sa responsabilité.**

Faites appel à un accompagnement professionnel en particulier pour :
- **valider l'analyse de risques et les statuts de conformité**, que l'IA a cotés à partir de déclarations et non d'observations ;
- **concevoir et vérifier l'architecture** : cloisonnement, pare-feu, bastion, sauvegardes ;
- **auditer** : audit interne, test d'intrusion, revue de configuration ;
- **répondre à un incident** : c'est un métier à part entière ;
- **trancher les questions juridiques** : périmètre NIS2, droit du travail, RGPD, contrats.

**Où trouver de l'aide**
- **Un RSSI à temps partagé** ou un cabinet de conseil en sécurité, comme le prévoit l'organisation proposée au chapitre 2.
- **Des prestataires qualifiés par l'ANSSI** : prestataires d'accompagnement et de conseil en sécurité (PACS), d'audit (PASSI) ou de réponse aux incidents (PRIS). ReCyF permet de se prévaloir de certaines de ces prestations lors d'un contrôle (objectifs 12, 14 et 15).
- **Des dispositifs publics** : cybermalveillance.gouv.fr (assistance et prestataires labellisés), les **CSIRT régionaux**, et pour la santé le **CERT Santé** et les **GRADeS** régionaux.
- **Votre infogéreur**, à condition qu'il soit contrôlé par un tiers et qu'il ne soit pas à la fois juge et partie.

> 🎯 **Le bon usage de l'IA dans une démarche NIS2** : elle vous permet d'arriver chez votre conseil avec un dossier déjà structuré (périmètre, risques, écarts, plan). Le temps de l'expert est alors consacré à ce qui compte : **vérifier, arbitrer, sécuriser**. Vous payez moins de temps de rédaction et plus d'expertise.

## 6.5 Et après ?

Les actions P1 ne sont qu'un début. Le SMSI vit ensuite au rythme de son cycle :
- **chaque trimestre** : comité sécurité, suivi du plan, indicateurs ;
- **chaque année** : revue de la liste des SI, des comptes et des droits, des règles de filtrage ; test de restauration ; exercice de crise ; mise à jour de l'analyse de risques ; audit interne ; **revue de direction** ;
- **à chaque évolution** : nouveau service, nouveau prestataire, incident, publication de la loi Résilience et de ses décrets ou nouvelle version de ReCyF.

Pour chacune de ces activités, les règles de ce guide restent valables : l'IA propose, vous vérifiez, un professionnel valide ce qui est critique, et la direction décide.

## 6.6 Check-list de fin d'étape

- [ ] Chaque action P1 a un responsable qui sait ce qu'il peut demander à l'IA, et ce qu'il ne doit pas lui confier
- [ ] Aucun secret ni aucune donnée personnelle n'a été transmis à l'IA
- [ ] Les documents produits par l'IA ont été relus, adaptés et validés par une personne compétente
- [ ] Les configurations proposées par l'IA ont été testées hors production avant déploiement
- [ ] La fiche réflexe incident est imprimée et les contacts d'urgence (prestataire, CSIRT, CERT Santé) sont connus
- [ ] Un accompagnement professionnel est identifié pour l'architecture, l'audit et la réponse aux incidents

## Sources
- ANSSI, *ReCyF* v2.5 du 17/03/2026 (document de travail) : [messervices.cyber.gouv.fr](https://messervices.cyber.gouv.fr/documents-ressources/20260317_NIS_V2_ReCyF_v2.5.pdf)
- ANSSI, *Guide d'hygiène informatique* ; recommandations relatives à l'authentification multifacteur et aux mots de passe : cyber.gouv.fr
- ANSSI, liste des prestataires qualifiés (PACS, PASSI, PRIS) : cyber.gouv.fr
- Cybermalveillance.gouv.fr : assistance et prestataires labellisés
- Directive (UE) 2022/2555, art. 20, 21 et 23

---

*Fin du guide.*
