# Cartographie de l'écosystème et des systèmes d'information — CIM3V

| | |
|---|---|
| Référence | SMSI-07 |
| Version | 0.2 — 2026-12-03 |
| Statut | Premier jet de l'IA, **corrigé à partir du relevé automatique** de l'hyperviseur (`outils/inventaire-cim3v-20261203.md`) ; NAS et réseau à relever |
| Rédaction | Pilote SMSI, avec assistance IA ; vérification technique par l'infogéreur |
| Classification | **Confidentiel** (expose l'architecture et ses faiblesses) |
| Réexamen | À chaque changement d'architecture, de prestataire ou d'interconnexion ; contrôle complet annuel |
| Exigences couvertes | ReCyF obj. 3.A (écosystème) et 5.A (cartographie des SI) ; ISO 27001:2022 mesures 5.9, 5.19, 5.22 ; guide de cartographie de l'ANSSI (vues écosystème et infrastructure logique) |

**Choix de méthode** (pris par défaut, révisables) :
- **Vues produites** : écosystème, applicative (dans SMSI-06), infrastructure logique et inventaire des ressources. Les vues physique et d'administration seront traitées aux étapes « architecture » et « administration ».
- **Format** : Markdown et schémas Mermaid dans le projet pour la méthode ; **GLPI** est envisagé comme outil d'inventaire pérenne **[lab]**.
- **Niveau de détail partagé avec l'IA** : produit et version, sans adresses IP, numéros de série ni identifiants. Ces données restent dans l'outil d'inventaire local.

---

## 1. Cartographie de l'écosystème (ReCyF 3.A)

### 1.1 Prestataires et fournisseurs informatiques

| ID | Prestataire | Prestation | Accès au SI | Contrat avec clauses de sécurité ? | Point de contact |
|---|---|---|---|---|---|
| PRE-01 | Infogéreur local | Maintenance des postes, serveurs et réseau | **Permanent, à distance, compte d'administration partagé** | Non | *à renseigner* |
| PRE-02 | Éditeur du RIS | Maintenance applicative, MSSanté | Ponctuel, à distance | Non | *à renseigner* |
| PRE-03 | Constructeur A (IRM, scanner) | Maintenance et télémaintenance | Boîtier et VPN du constructeur | Non | *à renseigner* |
| PRE-04 | Constructeur B (radiologie, mammographe, échographes) | Maintenance et télémaintenance | Boîtier et VPN du constructeur | Non | *à renseigner* |
| PRE-05 | Hébergeur certifié HDS | Portail patient, sauvegarde hors site | Flux sortants | Contrat HDS (clauses à vérifier : notification d'incident, réversibilité) | *à renseigner* |
| PRE-06 | Microsoft (Microsoft 365) | Messagerie interne, bureautique, stockage, visioconférence (SI-INF-05) | Service en ligne ; administration du tenant par l'infogéreur *(hypothèse)* | Conditions générales des services en ligne ; **non retenu pour des données de santé** | *à renseigner* |
| PRE-07 | Fournisseur d'accès Internet (Free) | Accès Internet des deux sites | — | Contrat grand public *(hypothèse)* | *à renseigner* |
| PRE-08 | Opérateur téléphonique | Téléphonie de l'accueil | — | — | *à renseigner* |
| PRE-09 | Éditeur du logiciel de facturation | Mises à jour, assistance | Ponctuel, à distance *(hypothèse)* | — | *à renseigner* |
| PRE-10 | Installateur de la vidéosurveillance | Maintenance | *À préciser* | — | *à renseigner* |

### 1.2 Interconnexions

| ID | Interconnexion | Sens | Moyen | Authentification | SI concernés |
|---|---|---|---|---|---|
| ITC-01 | Accès Internet | Sortant | Box Free | — | Tous |
| ITC-02 | Accès distants des radiologues | Entrant | VPN du NAS | Identifiant et mot de passe, **sans MFA** | SI-MET-01, 02 |
| ITC-03 | Accès distant de l'infogéreur | Entrant | VPN du NAS *(hypothèse)* | Compte partagé, **sans MFA** | Tous |
| ITC-04 | Télémaintenance des constructeurs | Entrant | Boîtiers ou VPN propres aux constructeurs | Gérée par les constructeurs | SI-MET-01 |
| ITC-05 | Liaison inter-sites | Bidirectionnel | VPN site à site **[simulé]** | Clés partagées *(hypothèse)* | Tous |
| ITC-06 | Téléradiologie vers la clinique | Sortant | VPN de la clinique | Comptes de la clinique | SI-TIE-01 |
| ITC-07 | Échanges d'images avec le CH | *À préciser* | *À préciser* | *À préciser* | SI-MET-01, SI-TIE-04 |
| ITC-08 | Transmission au CRCDC | Sortant | *À préciser* | *À préciser* | SI-TIE-03 |
| ITC-09 | Téléservices de l'Assurance maladie, DMP | Sortant | Internet | Cartes CPS | SI-MET-03, SI-TIE-02 |
| ITC-10 | MSSanté | Sortant | Service de l'éditeur du RIS | *À préciser* | SI-EXT-03 |
| ITC-11 | Portail patient | Sortant (dépôt) | Internet | *À préciser* | SI-EXT-01 |
| ITC-12 | Sauvegarde hors site | Sortant | Internet | *À préciser* | SI-EXT-02 |
| ITC-13 | Microsoft 365 | Bidirectionnel | Internet | Mot de passe, MFA *à vérifier* | SI-INF-05 ; possible sortie de données de santé vers des messageries personnelles *(hypothèse, voir K10)* |

## 2. Infrastructure logique (situation actuelle)

```mermaid
flowchart LR
    INTERNET((Internet))
    subgraph EXT[Accès distants]
        RAD[Radiologues<br/>consoles + PC perso]
        INFO[Infogéreur]
        CONS[Constructeurs]
    end
    INTERNET --- RAD & INFO
    CONS -. boîtier / VPN constructeur .-> MOD
    INTERNET --- BOX[Box Free<br/>NAT, redirection des ports VPN]
    BOX --- NAS
    subgraph NASZ[NAS Synology — équipement unique]
        NAS[Pare-feu · VPN · Annuaire<br/>Fichiers · Sauvegardes]
    end
    subgraph LAN[Sous-réseau LAN — non cloisonné]
        PVE[Proxmox VE 9.2<br/>LXC DNS Pi-hole · LXC Docker : Orthanc, OHIF, RIS, Portainer, Immich · LXC Gitea · VM Guacamole]
        POSTES[Postes et consoles]
        MOD[Modalités<br/>IRM, scanner, radio, mammo, écho]
        FACT[Poste de facturation]
    end
    subgraph WIFI[Sous-réseau Wi-Fi]
        WF[Wi-Fi]
    end
    subgraph VIDEO[Sous-réseau vidéosurveillance]
        CAM[Caméras et enregistreur]
    end
    NAS --- LAN
    NAS --- WIFI
    NAS --- VIDEO
    LAN -. VPN site à site .- ANT[Antenne Vallée-Basse<br/>salle de radiologie, écho, 3 postes]
    POSTES -. VPN clinique .-> CLIN[(PACS clinique)]
```

**Lecture du schéma.** Tous les flux entrants passent par le NAS, qui cumule les rôles de pare-feu, de terminaison VPN, d'annuaire et de cible de sauvegarde. Dans le LAN, les serveurs, les postes, les modalités et le poste de facturation ne sont pas séparés. Le routage et le filtrage entre les sous-réseaux sont **à vérifier** : quel équipement route entre eux, et quelles règles s'appliquent ?

## 3. Inventaire des ressources (vue technique)

Niveau de détail retenu : ce qu'il faut pour savoir, **le jour où un bulletin d'alerte paraît**, si l'on est concerné (ReCyF 5.A).

| ID     | Type                | Produit                                      | Version                              | Rôle                                                           | SI                | Site                 | Exposé à Internet      | Criticité    |
| ------ | ------------------- | -------------------------------------------- | ------------------------------------ | -------------------------------------------------------------- | ----------------- | -------------------- | ---------------------- | ------------ |
| RES-01 | Équipement réseau   | Box Free                                     | *à relever*                          | Accès Internet, NAT                                            | SI-INF-02         | Principal            | **Oui**                | Haute        |
| RES-02 | Stockage / sécurité | NAS Synology (DSM)                           | *à relever*                          | Pare-feu, VPN, annuaire, fichiers, sauvegardes                 | SI-INF-01, 02, 04 | Principal            | **Oui** (VPN)          | **Critique** |
| RES-03 | Hyperviseur         | Proxmox VE sur Debian 13                     | **9.2.4** (noyau 7.0.14-5-pve)       | Hébergement des conteneurs et des VM                           | SI-INF-03         | Principal            | Non                    | **Critique** |
| RES-04 | LXC 102 (Debian 13) | Pi-hole (DNS et filtrage)                    | *à relever*                          | Résolution de noms interne, filtrage des domaines malveillants | SI-INF-02         | Principal            | Non                    | Haute        |
| RES-05 | LXC 101 (Debian 13) | Docker Engine                                | **29.6.2** (4 paquets en attente)    | Héberge Orthanc, OHIF, RIS, Portainer                          | SI-INF-03         | Principal            | Non                    | **Critique** |
| RES-06 | Conteneur           | Orthanc (PACS)                               | *[à déployer]*                       | Stockage DICOM                                                 | SI-MET-01         | Principal            | Non                    | **Critique** |
| RES-07 | Conteneur           | OHIF Viewer                                  | *[à déployer]*                       | Visualisation                                                  | SI-MET-01         | Principal            | Non                    | Haute        |
| RES-08 | Conteneur           | RIS simulé                                   | *[à déployer]*                       | Rendez-vous, comptes rendus                                    | SI-MET-02         | Principal            | Non                    | **Critique** |
| RES-09 | VM 105 (Debian)     | Apache Guacamole                             | *[à déployer]*                       | Bastion d'accès distant                                        | SI-INF-02         | Principal            | *À décider*            | Haute        |
| RES-10 | Équipement réseau   | Switchs (partiellement administrables)       | *à relever*                          | Réseau local                                                   | SI-INF-02         | Les deux             | Non                    | Haute        |
| RES-11 | Sûreté              | Caméras et enregistreur                      | *à relever*                          | Vidéosurveillance                                              | SI-SUR-01         | Les deux             | *À vérifier*           | Moyenne      |
| RES-12 | Poste               | Postes Windows (environ 25)                  | *à relever*                          | Bureautique, RIS                                               | SI-INF-06         | Les deux             | Non                    | Haute        |
| RES-13 | Poste               | Consoles de diagnostic (6)                   | *à relever*                          | Interprétation                                                 | SI-INF-06         | Principal, domiciles | Non                    | Haute        |
| RES-14 | Dispositif médical  | Modalités (IRM, scanner, radio, mammo, écho) | *à relever auprès des constructeurs* | Acquisition d'images                                           | SI-MET-01         | Les deux             | Via la télémaintenance | **Critique** |
| RES-15 | Poste               | Poste de facturation SESAM-Vitale            | *à relever*                          | Facturation                                                    | SI-MET-03         | Principal            | Non                    | Haute        |
| RES-16 | Conteneur           | Portainer CE                                 | **2.39.4**                           | Console d'administration Docker                                | SI-INF-03         | Principal            | Non                    | Haute        |
| RES-17 | LXC 104 (Debian 13) | Gitea                                        | *à relever*                          | Forge interne : documentation SMSI, configurations             | SI-INF-03         | Principal            | Non                    | Moyenne      |
| RES-18 | Conteneurs          | Immich (photothèque, 4 conteneurs)           | server v3                            | **Service non référencé** (voir K7)                            | —                 | Principal            | Non                    | —            |

> Les **adresses IP, numéros de série et identifiants** de ces ressources ne figurent pas dans ce document. Ils sont collectés localement (§ 4) et conservés dans l'outil d'inventaire, à accès restreint.

## 4. Collecte des versions : comment compléter l'inventaire sans tout saisir à la main

Le script `01-smsi/outils/collecte-inventaire.sh` relève automatiquement les produits et les versions sur l'hyperviseur Proxmox (version, VM, conteneurs LXC et les conteneurs Docker qu'ils hébergent). Il est **exécuté en local** et produit un fichier que la pilote relit **avant** de le partager. Le NAS et les équipements réseau se relèvent depuis leurs interfaces d'administration (DSM : Panneau de configuration › Infos ; switchs : page d'état).

## 5. Constats

| # | Constat | Suite |
|---|---|---|
| K1 | **Aucun point de contact** n'est référencé pour les prestataires (ReCyF 3.A.2) | Compléter la colonne « point de contact » |
| K2 | **Aucun contrat** ne comporte de clauses de sécurité ni d'obligation de notification (ReCyF 3.B) | Volet fournisseurs |
| K3 | Les accès distants (radiologues, infogéreur) sont **sans MFA** ; celui de l'infogéreur utilise un **compte partagé** | Mesure urgente (J4) |
| K4 | Les télémaintenances des constructeurs entrent **directement dans le LAN** des modalités | Architecture, fournisseurs |
| K5 | Le NAS est l'unique point d'entrée **et** la cible de sauvegarde : sa compromission donne accès à tout, sauvegardes comprises | EBIOS RM, continuité |
| K6 | Les versions ne sont connues que pour l'hyperviseur et Portainer : pour le reste, il est **impossible de savoir si CIM3V est concernée par un bulletin d'alerte** | Compléter la collecte (§ 4), puis processus de veille (ReCyF 5.B) |
| K7 | Le relevé révèle un **service non référencé** (photothèque Immich, installée par un associé) sur le même hôte Docker que le PACS : informatique « fantôme » | Comité sécurité : retrait ou déplacement ; règle « aucune installation sans validation » dans la charte |
| K9 | Mises à jour irrégulières : 4 paquets en attente sur l'hôte Docker, conteneurs non mis à jour depuis environ 4 mois, étiquettes d'images flottantes (version exacte inconnue) | Processus de maintien en condition de sécurité (ReCyF 5.B) ; versions épinglées |
| K10 | **Usage détourné possible de la messagerie interne** *(hypothèse non formalisée, à confirmer)* : des données de santé pourraient sortir par Microsoft 365 vers des messageries personnelles de patients (Gmail ou autres). Aucune règle d'usage n'existe | Confirmer l'hypothèse (R6) ; règle d'usage ; canal prévu pour les patients (portail patient) et les professionnels (MSSanté) ; sensibilisation ; mesures techniques à évaluer (alerte sur les envois externes avec pièces jointes médicales) |
| K8 | Les applications métier tournent dans des **conteneurs LXC**, qui partagent le noyau de l'hyperviseur : le cloisonnement est plus faible qu'avec des VM | Architecture (ReCyF obj. 7) |

## 6. Validation

| Rôle | Nom | Date | Décision |
|---|---|---|---|
| Infogéreur (exactitude technique) | | | ☐ Conforme ☐ À corriger |
| Comité sécurité | | | ☐ Validé ☐ À revoir |
