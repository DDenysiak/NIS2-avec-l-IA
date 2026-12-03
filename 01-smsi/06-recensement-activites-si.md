# Recensement des activités, des services et des systèmes d'information — CIM3V

| | |
|---|---|
| Référence | SMSI-06 |
| Version | 0.1 — 2026-12-03 |
| Statut | **Premier jet produit par l'IA** à partir de la fiche d'identité et de SMSI-04, à corriger par la pilote puis à valider en comité sécurité |
| Rédaction | Pilote SMSI, avec assistance IA |
| Classification | **Confidentiel** |
| Réexamen | **Annuel** (exigence ReCyF 1.3) et à chaque nouvelle activité ou nouveau SI |
| Exigences couvertes | ReCyF obj. 1 (1.1 à 1.3) ; ISO 27001:2022 mesures 5.9 et 5.12 ; prépare l'atelier 1 d'EBIOS RM |

> Les éléments marqués *(hypothèse)* ont été déduits par l'IA sans confirmation. La pilote doit les valider ou les corriger.

---

## 1. Échelle des besoins de sécurité

Chaque activité est cotée selon quatre critères : **D**isponibilité, **I**ntégrité, **C**onfidentialité et **T**raçabilité. L'échelle compte quatre niveaux.

| Niveau | Disponibilité (interruption maximale supportable) | Intégrité | Confidentialité | Traçabilité |
|---|---|---|---|---|
| 1 | Plus d'une semaine | Erreurs tolérées | Public | Aucune exigence |
| 2 | 1 à 7 jours | Erreurs détectables et corrigibles | Interne | Utile |
| 3 | 4 à 24 heures | Aucune erreur non détectée | Confidentiel (données personnelles) | Nécessaire (qui a fait quoi) |
| 4 | Moins de 4 heures | Exactitude indispensable (sécurité du patient) | Secret médical, données de santé | Obligatoire et opposable |

## 2. Activités et services (ReCyF 1.1)

ReCyF demande de lister **toutes** les activités, y compris celles qui ne relèvent pas directement de la santé.

| ID | Activité / service | Responsable | SI qui la supportent | D | I | C | T |
|---|---|---|---|---|---|---|---|
| ACT-01 | Imagerie en coupe (IRM, scanner) | Cadre technique *(hypothèse)* | SI-MET-01, SI-MET-02, SI-INF-01 à 04, SI-INF-06 | 4 | 4 | 4 | 3 |
| ACT-02 | Radiologie conventionnelle, mammographie, échographie (2 sites) | Cadre technique *(hypothèse)* | SI-MET-01, SI-MET-02, SI-INF-01 à 04, SI-INF-06 | 3 | 4 | 4 | 3 |
| ACT-03 | Interprétation et comptes rendus (sur site et à distance) | Référent métier (radiologue associé) | SI-MET-01, SI-MET-02, SI-INF-01 à 04, SI-INF-06, SI-EXT-03 | 4 | 4 | 4 | 4 |
| ACT-04 | Téléradiologie de nuit et de week-end pour la clinique | Président | SI-INF-02, SI-INF-06, SI-TIE-01 | 4 | 4 | 4 | 4 |
| ACT-05 | Dépistage organisé du cancer du sein (première lecture, transmission) | Radiologue référent dépistage *(hypothèse)* | SI-MET-01, SI-MET-02, SI-TIE-03 | 2 | 4 | 4 | 3 |
| ACT-06 | Accueil, prise de rendez-vous | Responsable de l'accueil *(hypothèse)* | SI-MET-02, SI-INF-05, téléphonie | 3 | 3 | 3 | 2 |
| ACT-07 | Facturation et télétransmission à l'Assurance maladie | Pilote (responsable administrative) | SI-MET-03, SI-TIE-02 | 2 | 4 | 3 | 3 |
| ACT-08 | Mise à disposition des résultats (patients, prescripteurs, DMP) | Référent métier | SI-MET-02, SI-EXT-01, SI-EXT-03, SI-TIE-02 | 2 | 4 | 4 | 3 |
| ACT-09 | Gestion administrative, RH, comptabilité | Pilote | SI-INF-01, SI-INF-04, SI-INF-05, SI-INF-06 | 2 | 3 | 3 | 2 |
| ACT-10 | Sûreté des locaux (vidéosurveillance) | Pilote | SI-SUR-01 | 2 | 2 | 3 | 3 |
| ACT-11 | Partage d'IRM avec le centre hospitalier | Président | SI-MET-01, SI-MET-02, SI-TIE-04 | 3 | 4 | 4 | 3 |

## 3. Systèmes d'information (ReCyF 1.2)

ReCyF distingue trois cas, et un point est essentiel : **un SI externalisé reste sous la responsabilité de l'entité**. Il ne devient pas un « SI tiers ».

### 3.1 SI métier
| ID | SI | Composants principaux | Hébergement |
|---|---|---|---|
| SI-MET-01 | Imagerie : production, stockage, visualisation | Modalités, PACS Orthanc, visualiseur OHIF, consoles de diagnostic | Site principal **[lab]** ; modalités **[simulé]** |
| SI-MET-02 | RIS : rendez-vous, dossier radiologique, comptes rendus, liste de travail DICOM | RIS simulé | Site principal **[lab]** |
| SI-MET-03 | Facturation SESAM-Vitale | Logiciel éditeur, lecteurs de cartes CPS/Vitale | Poste dédié **[simulé]** |

### 3.2 SI d'infrastructure
| ID | SI | Composants principaux | Hébergement |
|---|---|---|---|
| SI-INF-01 | Identités et authentification | Synology Directory Server | NAS **[lab]** |
| SI-INF-02 | Réseau, accès Internet, accès distants | Box Free, pare-feu et VPN du NAS, switchs, Wi-Fi, liaison inter-sites | **[lab]** / liaison inter-sites **[simulé]** |
| SI-INF-03 | Hébergement | Hyperviseur Proxmox VE 9.2 : conteneurs LXC (DNS Pi-hole, hôte Docker, forge Gitea) et VM (bastion Guacamole) | **[lab]** |
| SI-INF-04 | Stockage et sauvegarde locale | Partages et sauvegardes du NAS | **[lab]** |
| SI-INF-05 | Messagerie et bureautique en ligne | **Microsoft 365** (Exchange Online, OneDrive, Teams) | Externalisé **[simulé]** |
| SI-INF-06 | Postes de travail et consoles (y compris télé-interprétation) | Environ 25 postes Windows, 6 consoles, ordinateurs personnels utilisés de fait | **[simulé]** |
| SI-SUR-01 | Vidéosurveillance | Caméras, enregistreur | **[lab]** |

### 3.3 SI externalisés (sous la responsabilité de CIM3V)
| ID | SI | Prestataire |
|---|---|---|
| SI-EXT-01 | Portail patient | Hébergeur certifié HDS |
| SI-EXT-02 | Sauvegarde hors site | Hébergeur certifié HDS |
| SI-EXT-03 | Messagerie sécurisée de santé | Éditeur du RIS |

### 3.4 SI tiers (hors responsabilité de CIM3V, mais interconnectés)
| ID | SI tiers | Responsable | Interconnexion |
|---|---|---|---|
| SI-TIE-01 | PACS et SI de la clinique Saint-Aubin | DSI de la clinique | VPN de la clinique, comptes gérés par la clinique |
| SI-TIE-02 | Téléservices de l'Assurance maladie et DMP | Assurance maladie, État | Flux sortants |
| SI-TIE-03 | SI du centre régional de coordination des dépistages | CRCDC | Transmission des résultats *(mode à préciser)* |
| SI-TIE-04 | SI du centre hospitalier | DSI du CH | Échanges d'images DICOM *(mode à préciser)* |

## 4. Exclusions (ReCyF 1.2)

**Aucun SI n'est exclu de l'application des objectifs de sécurité.**

L'exclusion de la vidéosurveillance (SI-SUR-01) a été examinée, puis écartée. Ses images sont des données personnelles (risque de divulgation). Et surtout, elle partage aujourd'hui le NAS et le réseau avec les SI critiques, si bien que sa compromission peut servir de point d'entrée et provoquer **indirectement** l'interruption des activités. ReCyF précise que les mesures de sécurité en place ne suffisent pas à justifier qu'un SI n'est pas exposé.

> Ce raisonnement sera repris dans l'analyse de risques : un SI « secondaire » mal cloisonné expose les SI critiques.

## 5. Constats issus du recensement

| # | Constat | Lien |
|---|---|---|
| C1 | Les SI-INF-01, 02 et 04 (identités, accès distants, sauvegardes) reposent sur **le même équipement** (le NAS) : **toutes les activités** en dépendent | EBIOS RM, continuité |
| C2 | ACT-03 et ACT-04 ont un besoin de disponibilité de niveau 4 (téléradiologie de nuit), alors que l'hébergement repose sur un hyperviseur unique sans plan de reprise | Continuité (ReCyF obj. 13) |
| C3 | Des ordinateurs personnels accèdent à des données de santé (SI-INF-06) | Accès distants (ReCyF obj. 8) |
| C4 | Les modes d'échange avec le CRCDC et le CH ne sont pas connus | Écosystème (ReCyF obj. 3) |
| C5 | Aucun responsable n'était désigné pour les activités : les responsables ci-dessus sont proposés | À valider en comité |
| C6 | **Usage détourné possible de la messagerie interne** *(hypothèse non formalisée, à confirmer)* : envoi de données de santé par Microsoft 365 (SI-INF-05), prévu pour la messagerie interne, vers des messageries personnelles de patients (Gmail ou autres). Si l'hypothèse se confirme : sortie de données de santé hors de tout canal prévu, risque d'erreur de destinataire, aucune garantie de confidentialité. **Aucune règle d'usage n'existe** | Confirmer ou infirmer (entretiens, analyse des flux sortants de la messagerie) ; règle d'usage ; canal prévu pour l'envoi aux patients (portail patient, MSSanté) |

## 6. Points à préciser

| # | Point | Qui peut répondre |
|---|---|---|
| R1 | Confirmer les responsables d'activité proposés | Président, comité sécurité |
| R2 | Valider la cotation D/I/C/T de chaque activité | Responsables d'activité, référent métier |
| R3 | Mode de transmission des résultats au CRCDC (plateforme web, MSSanté, support physique ?) | Radiologue référent dépistage |
| R4 | Mode d'échange des images avec le CH (VPN, DICOM sur Internet, plateforme régionale ?) | Cadre technique |
| R5 | ~~Éditeur de la messagerie~~ : **Microsoft 365**, messagerie interne (résolu le 2026-12-03). Restent à préciser : type d'abonnement, MFA activée, localisation des données | Infogéreur |
| R6 | Les salariés envoient-ils réellement des données de santé par la messagerie vers des adresses personnelles de patients ? *(hypothèse non formalisée, à confirmer)* | Pilote (entretiens), infogéreur (statistiques des flux sortants) |

## 7. Validation

| Instance | Date | Décision |
|---|---|---|
| Comité sécurité (validation annuelle de la liste) | | ☐ Validé ☐ À revoir |
