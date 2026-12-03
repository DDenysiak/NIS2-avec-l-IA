# Relevé d'inventaire CIM3V — hyperviseur du site principal — 2026-12-03

| | |
|---|---|
| Version | 0.2 — 2026-12-03 (second relevé, avec le détail des conteneurs LXC) |
| Source | Relevé brut produit par le script `collecte-inventaire.sh`, exécuté en local sur l'infrastructure de démonstration (**non publié**), puis transposé à la structure fictive CIM3V |
| Rédaction | Pilote SMSI, avec assistance IA |
| Classification | **Confidentiel** |
| Utilisation | Complète SMSI-07 § 3 (inventaire des ressources) |

> **Comment lire ce document.** Le relevé brut vient du laboratoire réel du projet. Chaque ressource y est **rattachée à son rôle dans CIM3V**. Les rôles fictifs qui ne sont pas encore déployés dans le laboratoire sont marqués **[à déployer]**.

---

## 1. Correspondance entre le laboratoire et CIM3V

| Relevé brut | Type | Rôle dans CIM3V | SI CIM3V | Statut |
|---|---|---|---|---|
| Hôte `proxmox` | Hyperviseur | **Hyperviseur unique du site principal** | SI-INF-03 | **[lab]** |
| LXC 101 `docker` | Conteneur LXC | **Hôte Docker des applications métier** (PACS, visualiseur, RIS) | SI-INF-03 | **[lab]** ; applications métier **[à déployer]** |
| LXC 102 `pihole` | Conteneur LXC | **DNS interne avec filtrage** des domaines malveillants | SI-INF-02 | **[lab]** |
| LXC 104 `gitea` | Conteneur LXC | **Forge interne** : versionnement de la documentation SMSI et des configurations | SI-INF-03 | **[lab]** |
| VM 105 `debian` | Machine virtuelle | **Bastion d'accès distant** (Apache Guacamole), isolé dans une VM dédiée | SI-INF-02 | **[lab]** ; Guacamole **[à déployer]** |
| Conteneur `portainer` | Docker | **Console d'administration Docker** | SI-INF-03 | **[lab]** |
| Conteneurs `immich_*` (4) | Docker | **Service non référencé** : photothèque installée par un associé sur l'hyperviseur de production (voir § 4) | — | **[lab]**, usage pédagogique |

## 2. Inventaire des ressources de l'hyperviseur

| ID | Ressource | Produit | Version relevée | Rôle CIM3V | Criticité | Observations |
|---|---|---|---|---|---|---|
| RES-03 | Hyperviseur | Proxmox VE (pve-manager) sur Debian GNU/Linux 13 « trixie » | **9.2.4**, noyau 7.0.14-5-pve | Hébergement de tous les services du site principal | **Critique** | À jour (0 paquet en attente) ; Docker absent de l'hôte (bonne pratique) ; nœud unique |
| RES-04 | LXC 102 | Pi-hole sur Debian 13 | Système **Debian 13** ; Pi-hole *non détecté par le script* | DNS interne, filtrage | Haute | Système à jour (0 paquet en attente) |
| RES-05 | LXC 101 | Docker Engine sur Debian 13 | **29.6.2** | Hôte des applications métier | **Critique** | **4 paquets système en attente** ; conteneurs non redémarrés depuis environ 4 mois |
| RES-06 | Docker | Orthanc (PACS) | **[à déployer]** | Stockage DICOM | **Critique** | À installer dans LXC 101 |
| RES-07 | Docker | OHIF Viewer | **[à déployer]** | Visualisation | Haute | À installer dans LXC 101 |
| RES-08 | Docker | RIS simulé | **[à déployer]** | Rendez-vous, comptes rendus | **Critique** | À installer dans LXC 101 |
| RES-09 | VM 105 | Apache Guacamole | **[à déployer]** | Bastion d'accès distant | Haute | Système invité : Linux (Debian) |
| RES-16 | Docker | Portainer CE | **2.39.4** | Administration des conteneurs | Haute | **Interface d'administration** : accès à restreindre au réseau d'administration, MFA ; en service depuis environ 4 mois sans redémarrage |
| RES-17 | LXC 104 | Gitea sur Debian 13 | Système **Debian 13** ; Gitea *non détecté par le script* | Forge documentaire et configurations | Moyenne | Système à jour (0 paquet en attente) ; contient la documentation confidentielle du SMSI |
| RES-18 | Docker | Immich (serveur, ML, PostgreSQL 14, Valkey 9) | étiquettes **v3** (flottante), postgres **14-vectorchord0.4.3**, valkey **9** | **Hors usage professionnel** | — | Voir § 4 ; en service depuis environ 4 mois |

## 3. Ce que le relevé apporte

- **Versions désormais connues** pour l'hyperviseur et Portainer. En cas de bulletin d'alerte sur Proxmox VE 9.x ou Portainer 2.39, CIM3V peut répondre immédiatement (ReCyF 5.A).
- **Les applications sont des conteneurs LXC**, et non des VM comme le supposait le premier jet. Cela a des conséquences sur le cloisonnement : un conteneur LXC partage le noyau de l'hyperviseur, alors qu'une VM a le sien. SMSI-07 est corrigé en conséquence.
- **Une bonne pratique existe déjà** : le DNS interne filtre les domaines malveillants (Pi-hole). C'est une mesure à valoriser dans l'analyse de conformité (ReCyF obj. 9).
- **Le second relevé détaille l'intérieur des LXC** : tous sont sous Debian 13, l'hôte Docker utilise Docker Engine 29.6.2, et Docker n'est pas installé directement sur l'hyperviseur, ce qui est une bonne pratique.
- **L'état des mises à jour est contrasté.** L'hyperviseur, le DNS et la forge sont à jour. L'hôte Docker, qui hébergera les applications de santé, a **4 paquets en attente**, et ses conteneurs n'ont pas été redémarrés, donc pas mis à jour, **depuis environ 4 mois**.
- **Les étiquettes flottantes empêchent de connaître la version exacte.** L'image `immich-server:v3` désigne « la dernière v3 téléchargée », pas une version précise. Face à un bulletin d'alerte visant une version donnée, on ne peut pas conclure (ReCyF 5.A). Pour les applications métier, il faudra **épingler des versions exactes**.
- **Limites du script, corrigées** : il ne voyait pas les conteneurs Docker lancés à l'intérieur d'un LXC (corrigé au premier relevé), puis il n'a pas trouvé Pi-hole ni Gitea, installés dans `/usr/local/bin`, un dossier absent du chemin de recherche de `pct exec`. Le script force désormais ce chemin.

## 4. Constat : un service non référencé sur l'hyperviseur de production

Le relevé fait apparaître **une photothèque (Immich)**, que personne n'avait mentionnée lors du bilan initial. Transposé à CIM3V : un associé l'a installée pour ses photos personnelles, avec l'aide de l'infogéreur, sur le même hyperviseur et le même hôte Docker que le PACS.

| Risque | Explication |
|---|---|
| Surface d'attaque | Une application supplémentaire, non suivie, partage le même hôte Docker que les applications de santé |
| Ressources | Le module d'apprentissage automatique d'Immich consomme beaucoup de processeur et de mémoire, au détriment du PACS |
| Confidentialité | Des données personnelles non professionnelles sont stockées sur un SI de santé |
| Gouvernance | Un service a été installé sans décision ni inventaire : c'est de l'informatique « fantôme » |

**Suites proposées :** inscrire le cas à l'ordre du jour du comité sécurité ; décider du retrait du service ou de son déplacement hors du SI de production ; ajouter à la charte la règle « aucune installation sans validation de la pilote SMSI ».

> 💡 C'est exactement le rôle d'un relevé automatique : **il montre la réalité, pas ce que l'on croit savoir.**

## 5. Constats sur le maintien en condition de sécurité (ReCyF 5.B)

| # | Constat | Suite proposée |
|---|---|---|
| M1 | 4 paquets système en attente sur l'hôte Docker (LXC 101) | Appliquer les mises à jour ; définir une fréquence (par exemple mensuelle, et immédiate pour les correctifs critiques) |
| M2 | Conteneurs Docker en service depuis environ 4 mois sans mise à jour | Processus de mise à jour des images, avec sauvegarde préalable et test |
| M3 | Étiquettes d'images flottantes (`v3`) | Épingler les versions exactes des applications métier (Orthanc, OHIF, RIS) et les tracer dans l'inventaire |
| M4 | Versions de Pi-hole et Gitea non relevées | Relancer le script corrigé |
