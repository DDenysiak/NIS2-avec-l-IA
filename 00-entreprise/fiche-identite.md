# Fiche d'identité — Centre d'Imagerie Médicale des Trois Vallées (CIM3V)

> **Entreprise fictive** créée pour le projet pédagogique SMSI / NIS2. Toute ressemblance avec une structure existante serait fortuite.
> Les éléments marqués **[lab]** sont réellement déployés sur l'infrastructure de démonstration ; ceux marqués **[simulé]** sont décrits sans être déployés.

Version 0.2 — 2026-12-03 — statut : **validée** (choix d'infrastructure arrêtés)

---

## 1. Identité juridique et économique

| Élément | Valeur |
|---|---|
| Raison sociale | CIM3V — Centre d'Imagerie Médicale des Trois Vallées |
| Forme juridique | SELAS (société d'exercice libéral par actions simplifiée) |
| Activité (NAF) | 86.22A — Activités de radiodiagnostic et de radiothérapie |
| Associés exerçants | 6 médecins radiologues |
| Salariés | 24 (voir § 3) |
| **Effectif au sens de la recommandation 2003/361/CE** | **30** (salariés + associés exerçant une activité régulière) |
| Chiffre d'affaires (dernier exercice) | **12,4 M€** |
| Total de bilan | **14,1 M€** (équipements lourds : IRM, scanner, en crédit-bail ou en propre) |
| Liens capitalistiques | Aucune entreprise partenaire ou liée (associés personnes physiques) |

**Conséquence pour NIS2** (à démontrer au chapitre 1) : moins de 50 personnes, mais chiffre d'affaires **et** bilan supérieurs à 10 M€. L'entreprise sort donc de la catégorie « petite entreprise » et devient une **moyenne entreprise**. Comme c'est un prestataire de soins de santé (annexe I, secteur santé), elle est une **entité importante**.

## 2. Activité et clients

### Activité
- Imagerie diagnostique : IRM, scanner (TDM), radiologie conventionnelle, mammographie (dépistage organisé), échographie.
- Environ **55 000 examens par an**.
- Interprétation et compte rendu par les radiologues, sur site ou à distance (télé-interprétation depuis le domicile).

### Clients et bénéficiaires
| Client | Nature de la relation | Enjeu |
|---|---|---|
| Patients de ville (environ 80 % de l'activité) | Examens sur prescription | Disponibilité, confidentialité des données de santé |
| Clinique Saint-Aubin (privée, environ 200 lits) | Contrat de prestation d'imagerie (scanner, IRM) et de **téléradiologie de nuit et de week-end** | Continuité de service : examens urgents |
| Centre hospitalier de la vallée | Convention de partage d'IRM (créneaux réservés) | Continuité, échange d'images |
| Programme de dépistage organisé du cancer du sein | Mammographies de dépistage (première lecture) | Transmission au centre régional de coordination des dépistages |

> 📌 **Encadré à venir dans le guide (option 3)** : la clinique et le CH sont eux-mêmes soumis à NIS2 et doivent maîtriser la sécurité de leur chaîne d'approvisionnement (art. 21.2.d). Même si CIM3V était sous les seuils, ils lui imposeraient une bonne partie des exigences par contrat.

## 3. Organisation et personnes

| Fonction | Nombre | Rôle dans le projet |
|---|---|---|
| Direction : président (radiologue associé) | 1 | **Sponsor**, porte la responsabilité NIS2 de la direction (art. 20) |
| Radiologues associés | 5 | Utilisateurs à privilèges métier (PACS, RIS) |
| Responsable administrative et qualité | 1 | **Pilote du projet** (personnage joué par l'utilisateur) : non spécialiste, référente informatique de fait |
| Manipulateurs en électroradiologie (MERM) | 11 | Pilotent les modalités et alimentent le PACS |
| Secrétaires médicales / accueil | 8 | RIS, prise de rendez-vous, facturation |
| Comptabilité / facturation | 2 | Facturation SESAM-Vitale, tiers payant |
| Cadre technique / physique médicale | 1 | Lien avec les constructeurs, radioprotection |
| Service informatique interne | **0** | Informatique confiée à un prestataire local (infogérance partielle) |

## 4. Sites

| Site | Description | Équipements |
|---|---|---|
| **Site principal** (Vallée-Haute) | Plateau technique complet, local technique informatique | IRM, scanner, radiologie, mammographe, 2 échographes, salle serveur (baie unique) |
| **Antenne** (Vallée-Basse, 12 km) | Petite antenne de proximité | 1 salle de radiologie, 1 échographe, 3 postes |
| Domiciles des radiologues | Télé-interprétation (astreintes, téléradiologie de nuit) | Consoles de diagnostic personnelles |

## 5. Système d'information

### 5.1 Applications métier (cœur de métier)
| Application | Fonction | Déploiement |
|---|---|---|
| **PACS — Orthanc** | Stockage et diffusion des images DICOM | Conteneur Docker, site principal **[lab]** |
| **Visualiseur — OHIF** | Visualisation web des images (radiologues, prescripteurs) | Conteneur Docker **[lab]** |
| **RIS** | Rendez-vous, dossier patient radiologique, comptes rendus, worklist DICOM pour les modalités | Application simulée en conteneur **[lab]** |
| Facturation SESAM-Vitale | Télétransmission vers l'Assurance maladie | Logiciel éditeur sur poste dédié **[simulé]** |
| Messagerie sécurisée de santé (MSSanté) | Envoi des comptes rendus aux prescripteurs | Service de l'éditeur du RIS **[simulé]** |
| Portail patient | Mise à disposition des images et des comptes rendus | **SaaS** chez un hébergeur certifié HDS **[simulé]** |
| DMP / Mon espace santé | Alimentation du dossier médical partagé | Via le RIS **[simulé]** |

### 5.2 Modalités (équipements biomédicaux)
IRM, scanner, salles de radiologie numérisée, mammographe, échographes : **[simulé]** (envoi d'images DICOM de test vers Orthanc).
- Systèmes d'exploitation embarqués souvent anciens, mises à jour soumises à la validation du constructeur (marquage CE dispositif médical).
- **Télémaintenance par les constructeurs** au moyen de leurs propres boîtiers ou VPN.

### 5.3 Infrastructure
| Composant | Rôle | Déploiement |
|---|---|---|
| **Hyperviseur Proxmox VE** (nœud unique) | Héberge les machines virtuelles de l'entreprise | **[lab]** |
| Conteneur LXC « DNS » — Pi-hole | DNS interne avec filtrage des domaines malveillants | **[lab]** |
| Conteneur LXC « Docker » | Orthanc, OHIF, RIS (à déployer), Portainer | **[lab]** |
| Conteneur LXC « forge » — Gitea | Versionnement de la documentation SMSI et des configurations | **[lab]** |
| VM « bastion » — Apache Guacamole | Accès distant des radiologues et du prestataire informatique, sans client lourd | **[lab]** (à installer) |
| **NAS Synology**, équipement « couteau suisse » | **Annuaire** (Synology Directory Server, compatible AD), partages de fichiers, **cible de sauvegarde locale**, **terminaison VPN** des accès distants, **pare-feu** | **[lab]** |
| Box opérateur (Free) | Routeur d'accès Internet ; seuls les ports du VPN sont redirigés vers le NAS | **[lab]** |
| Plans d'adressage | Sous-réseaux distincts : LAN (postes, serveurs, modalités), Wi-Fi, vidéosurveillance | **[lab]** |
| Switchs | Réseau local, **partiellement** administrables (VLAN 802.1Q sur une partie seulement) | **[lab]** |
| Liaison inter-sites | VPN site à site entre le site principal et l'antenne | **[simulé]** |
| **Vidéosurveillance** | Caméras et enregistreur (accueil, entrées, local technique) | **[lab]** |
| Postes de travail | Environ 25 postes Windows, 6 consoles de diagnostic | **[simulé]** |
| Messagerie et bureautique | **Microsoft 365** (Exchange Online, OneDrive, Teams), prévu pour la **messagerie interne** et la bureautique, **pas pour des données de santé** | **[simulé]** |
| Sauvegarde externalisée | Copie hors site chez un prestataire **certifié HDS** | **[simulé]** |

### 5.4 Prestataires et tiers clés
| Prestataire | Prestation | Accès au SI |
|---|---|---|
| Infogéreur local (TPE de 5 personnes) | Maintenance des postes, des serveurs et du réseau | Accès distant permanent avec un compte administrateur |
| Éditeur du RIS | Maintenance applicative, MSSanté | Accès distant ponctuel |
| Constructeurs des modalités (2 fabricants) | Maintenance et télémaintenance des équipements | Boîtiers et VPN propres au constructeur |
| Hébergeur HDS | Portail patient et sauvegarde externalisée | Flux sortants |
| Fournisseur d'accès Internet | Liens Internet des deux sites | — |
| Opérateur téléphonique | Téléphonie de l'accueil | — |

## 6. Données traitées
- **Données de santé** (RGPD art. 9) : images DICOM, comptes rendus, antécédents, environ 55 000 patients par an. Durée de conservation : 20 ans pour le dossier médical.
- Données d'identification et NIR (facturation).
- Données RH des salariés.
- Images de vidéosurveillance.

> Remarque sur HDS : CIM3V conserve **les données de ses propres patients** sur son site. Elle n'a donc pas besoin de la certification HDS pour cet usage. En revanche, **toute externalisation** de l'hébergement de ces données (portail patient, sauvegarde hors site) doit passer par un hébergeur certifié HDS.

## 7. Situation de départ (constat initial)
Situation réaliste d'une PME de santé qui n'a jamais formalisé sa sécurité. Elle alimentera l'analyse d'écarts et l'analyse de risques.

- Aucune politique de sécurité écrite ; une charte informatique datant de 2017, jamais diffusée aux nouveaux arrivants.
- Pas de responsable sécurité désigné ; la sécurité « c'est l'infogéreur ».
- Un **compte administrateur unique partagé** entre l'infogéreur et le cadre technique.
- Accès distant des radiologues via le VPN du NAS, **sans authentification multifacteur**.
- **Segmentation sommaire** : Wi-Fi, LAN et vidéosurveillance sont sur des plans d'adressage distincts, mais modalités, postes, serveurs et administration partagent le même LAN. Le filtrage entre zones n'est ni documenté ni vérifié.
- **Le NAS concentre les fonctions critiques** : annuaire, VPN, pare-feu, fichiers et sauvegardes. Sa compromission ou sa panne arrête l'authentification, les accès distants **et** la capacité de restauration.
- Sauvegardes sur le NAS, **dans la même salle que l'hyperviseur** ; copie externalisée mise en place il y a un an, jamais testée en restauration.
- Hyperviseur à nœud unique : point unique de défaillance pour le PACS et le RIS.
- Contrats prestataires sans clause de sécurité ni engagement de notification d'incident.
- Pas de procédure de gestion des incidents ; aucun lien avec le CERT Santé ou avec l'ANSSI. L'obligation de signalement aux autorités sanitaires (art. L.1111-8-2 du CSP) n'est pas connue, et la tentative d'hameçonnage de 2025 n'a pas été qualifiée.
- Postes de modalités sous des systèmes d'exploitation anciens, jamais intégrés au plan de mise à jour.
- **RGPD** : la responsable administrative et qualité fait office de DPO **sans désignation formelle auprès de la CNIL**. Le registre des traitements a été rempli une fois sur le modèle Excel de la CNIL, puis jamais mis à jour.
- **Télé-interprétation** : les radiologues disposent de consoles fournies par CIM3V, mais certains utilisent aussi leur **ordinateur personnel** pour les avis rapides.
- **Téléradiologie pour la clinique** : seul un contrat commercial existe, **sans clause de sécurité**. L'accès au PACS de la clinique passe par le VPN de celle-ci, avec des comptes créés par sa DSI.
- **Usage détourné possible de la messagerie** *(hypothèse non formalisée, à confirmer)* : Microsoft 365 sert à la messagerie interne. Il est courant, dans ce type de structure, que des salariés l'utilisent aussi pour des usages non prévus, par exemple envoyer des documents de patients vers leurs messageries personnelles (Gmail ou autres). Rien n'est formalisé : ni règle d'usage, ni constat établi.
- **Pas de CSE** (procès-verbal de carence aux dernières élections).
- Sensibilisation : aucune, à part un courriel d'alerte après une tentative d'hameçonnage en 2025.

---

## Choix d'infrastructure arrêtés (2026-12-03)
1. **Annuaire** : Synology Directory Server sur le NAS. C'est le choix typique d'une structure qui ne veut pas investir dans l'informatique.
2. **Accès Internet et pare-feu** : box Free (routage, redirection des seuls ports VPN), puis pare-feu du Synology. Plans d'adressage distincts pour LAN, Wi-Fi et vidéosurveillance.
3. **Switchs** : partiellement administrables, donc segmentation en partie démontrée et en partie simulée.
4. **NAS** : il garde au départ ses multiples rôles ; le plan de traitement les séparera.
5. **Situation de départ** (§ 7) : validée comme crédible.
