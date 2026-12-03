# Analyse de risques EBIOS RM simplifiée — CIM3V

| | |
|---|---|
| Référence | SMSI-08 |
| Version | 0.1 — 2026-12-03 |
| Statut | **Premier jet produit par l'IA** à partir de SMSI-01 à 07, à travailler en atelier puis à valider en comité sécurité |
| Rédaction | Pilote SMSI et RSSI externe, avec assistance IA |
| Classification | **Confidentiel** (décrit des scénarios d'attaque contre CIM3V) |
| Méthode | EBIOS Risk Manager v1.5 (ANSSI, septembre 2024), version allégée pour une PME |
| Réexamen | Cycle stratégique (ateliers 1 à 3) : tous les 3 ans ; cycle opérationnel (ateliers 4 et 5) : chaque année ; et à chaque incident ou changement majeur |
| Exigences couvertes | ISO 27001:2022 § 6.1.2, 6.1.3, 8.2, 8.3 ; NIS2 art. 21.1 et 21.2.a (« approche tous risques ») ; ReCyF obj. 16 *(non obligatoire pour une entité importante, réalisé volontairement)* |

> **Simplifications retenues** : les cinq ateliers sont conservés. Le nombre d'objets est limité (7 événements redoutés, 4 couples source de risque / objectif visé, 5 scénarios stratégiques) et les scénarios opérationnels sont décrits en quatre phases, sans arbre d'attaque détaillé. Les éléments marqués *(hypothèse)* sont à confirmer en atelier.

---

## Atelier 1 — Cadrage et socle de sécurité

### 1.1 Cadre de l'étude
- **Objectif** : identifier les risques numériques majeurs pour CIM3V, choisir les mesures de façon justifiée et alimenter le plan de traitement et la déclaration d'applicabilité.
- **Périmètre** : celui du SMSI (SMSI-04), c'est-à-dire toute l'entreprise.
- **Participants proposés** : président, pilote SMSI, RSSI externe, référent métier (radiologue), cadre technique ; infogéreur pour les ateliers 3 et 4.
- **Organisation proposée** : 4 demi-journées (ateliers 1-2, atelier 3, atelier 4, atelier 5).

### 1.2 Mission et valeurs métier
**Mission** : *réaliser et interpréter des examens d'imagerie médicale fiables, pour chaque patient, dans les délais.*

| ID | Valeur métier | Nature | Activités (SMSI-06) | Responsable |
|---|---|---|---|---|
| VM1 | Réaliser les examens d'imagerie | Processus | ACT-01, ACT-02, ACT-11 | Cadre technique |
| VM2 | Interpréter et rendre les résultats (comptes rendus, diffusion) | Processus | ACT-03, ACT-05, ACT-08 | Référent métier |
| VM3 | Assurer la téléradiologie de nuit pour la clinique | Processus | ACT-04 | Président |
| VM4 | Les données de santé des patients (images, comptes rendus, historique de 20 ans) | Information | Toutes | Président (responsable de traitement) |
| VM5 | Facturer et encaisser | Processus | ACT-07 | Pilote |

### 1.3 Biens supports
| Bien support | VM concernées | Référence |
|---|---|---|
| NAS Synology (annuaire, VPN, pare-feu, fichiers, sauvegardes) | Toutes | RES-02 |
| Hyperviseur Proxmox et hôte Docker (PACS, visualiseur, RIS) | VM1, VM2, VM4 | RES-03, RES-05 à 08 |
| Modalités | VM1, VM4 | RES-14 |
| Postes, consoles, ordinateurs personnels des radiologues | VM2, VM3, VM4 | RES-12, RES-13 |
| Microsoft 365 (messagerie, OneDrive) | VM2, VM4, VM5 | SI-INF-05 |
| Accès à la clinique (VPN et comptes de la clinique) | VM3 | ITC-06 |
| Poste de facturation, cartes CPS | VM5 | RES-15 |
| Infogéreur, constructeurs, éditeur du RIS | Toutes | PRE-01 à 04 |

### 1.4 Échelle de gravité
| Niveau | Libellé | Signification pour CIM3V |
|---|---|---|
| G4 | Critique | Mise en danger de patients (retard ou erreur de diagnostic) ; arrêt de l'activité de plus d'une semaine ; divulgation massive de données de santé ; survie de l'entreprise menacée |
| G3 | Grave | Arrêt de l'activité de 1 à 7 jours ; rupture de l'engagement envers la clinique ; divulgation limitée de données de santé ; sanction probable |
| G2 | Significative | Perturbation de quelques heures, contournable sur papier ; perte financière limitée |
| G1 | Mineure | Gêne sans conséquence pour les patients |

### 1.5 Événements redoutés
| ID | Événement redouté | VM | Impacts | Gravité |
|---|---|---|---|---|
| ER1 | Arrêt de la production et de l'interprétation des examens pendant plus de 24 heures | VM1, VM2 | Patients non pris en charge, examens urgents réorientés, perte de chiffre d'affaires | **G4** |
| ER2 | Indisponibilité de la téléradiologie de nuit | VM3 | Patients urgents de la clinique sans interprétation ; rupture contractuelle | **G4** |
| ER3 | Vol et divulgation massive de données de santé | VM4 | Atteinte au secret médical, chantage, sanctions CNIL et NIS2, perte de confiance | **G4** |
| ER4 | Altération d'images ou de comptes rendus (mauvais patient, contenu modifié) | VM2, VM4 | Erreur de diagnostic | **G4** |
| ER5 | Perte définitive d'images et de dossiers (historique) | VM4 | Perte de l'historique de comparaison, manquement à l'obligation de conservation | **G4** |
| ER6 | Divulgation ponctuelle de données de santé (mauvais destinataire, boîte aux lettres compromise) | VM4 | Atteinte à quelques patients, notification CNIL | **G3** |
| ER7 | Détournement de fonds (fraude au virement, faux RIB) | VM5 | Perte financière | **G2** |

### 1.6 Socle de sécurité (synthèse)
Référentiels applicables : **ReCyF objectifs 1 à 15**, RGPD, code de la santé publique, référentiel HDS (pour les prestataires), guide d'hygiène informatique de l'ANSSI. L'analyse détaillée de conformité à ReCyF sera produite à l'étape suivante. La synthèse ci-dessous s'appuie sur les constats déjà établis.

| Objectif ReCyF | État | Principaux écarts |
|---|---|---|
| 1 Recensement | Partiel | En cours (SMSI-06), à valider |
| 2 Gouvernance | Partiel | Documents rédigés, pas encore approuvés ; comité à installer |
| 3 Écosystème | **Non conforme** | Aucune clause de sécurité, aucun point de contact |
| 4 Ressources humaines | **Non conforme** | Aucune sensibilisation ; charte de 2017 non diffusée |
| 5 Maîtrise des SI | Partiel | Versions en partie connues ; mises à jour irrégulières |
| 6 Accès physiques | *À évaluer* | — |
| 7 Architecture | **Non conforme** | LAN non cloisonné ; NAS multi-rôles ; LXC partageant le noyau |
| 8 Accès distants | **Non conforme** | VPN sans MFA ; ordinateurs personnels |
| 9 Codes malveillants | Partiel | Filtrage DNS en place ; antivirus des postes *à vérifier* |
| 10 Identités et accès | **Non conforme** | Compte d'administration partagé ; pas de revue des droits |
| 11 Administration | **Non conforme** | Administration par un compte partagé, à distance, sans MFA |
| 12 Incidents | **Non conforme** | Aucune procédure ; obligations de notification inconnues |
| 13 Continuité | **Non conforme** | Restauration jamais testée ; hyperviseur unique |
| 14 Crises cyber | **Non conforme** | Aucune organisation de crise |
| 15 Exercices | **Non conforme** | Aucun exercice |

---

## Atelier 2 — Sources de risque

| ID | Source de risque (SR) | Objectif visé (OV) | Motivation | Ressources | Pertinence | Retenu |
|---|---|---|---|---|---|---|
| SR1 | Cybercriminels (groupes de rançongiciel) | Gain financier par **chiffrement et rançon** | Très forte : la santé paie souvent, car l'arrêt est critique | Importantes (outils industrialisés, courtiers d'accès initiaux) | **Élevée** | ✔ |
| SR2 | Cybercriminels | **Vol de données de santé** pour chantage ou revente | Forte | Importantes | **Élevée** | ✔ |
| SR3 | Escrocs | **Fraude au virement** (faux RIB, faux fournisseur) | Forte | Moyennes | Moyenne | ✔ |
| SR4 | Attaquant opportuniste | **Exploitation d'une vulnérabilité exposée** (VPN, NAS) pour s'installer, puis revente de l'accès | Moyenne | Automatisées (balayage d'Internet) | **Élevée** | ✔ (rattaché aux scénarios de SR1) |
| — | Hacktivistes | Déni de service, défiguration | Faible : CIM3V n'est pas une cible symbolique | — | Faible | ✗ |
| — | Acteur étatique | Espionnage | Très faible | — | Faible | ✗ |
| — | Salarié ou prestataire malveillant | Vengeance, sabotage | Faible *(hypothèse)* | Accès légitimes | Faible | ✗ (couvert par les mesures d'accès) |

> Les **erreurs non intentionnelles** (envoi au mauvais destinataire, suppression accidentelle) ne sont pas des sources de risque au sens d'EBIOS RM. Elles sont traitées par le socle de sécurité et par l'événement redouté ER6.

---

## Atelier 3 — Scénarios stratégiques

### 3.1 Parties prenantes de l'écosystème
Niveau de menace = (dépendance × pénétration) / (maturité × confiance), coté de 1 à 4 pour chaque critère.

| Partie prenante | Dépendance | Pénétration | Maturité cyber | Confiance | Menace | Zone |
|---|---|---|---|---|---|---|
| **Infogéreur** | 4 | 4 (administration permanente, compte partagé) | 1 | 2 | **8** | **Danger** |
| **Radiologues à distance** (ordinateurs personnels) | 4 | 3 | 1 | 2 | **6** | **Danger** |
| **Constructeurs** (télémaintenance) | 4 | 3 | 2 | 2 | **3** | Contrôle |
| Éditeur du RIS | 3 | 2 | 2 | 3 | 1 | Veille |
| Microsoft 365 (prestataire) | 3 | 3 | 4 | 3 | 0,75 | Veille (mais comptes utilisateurs à protéger) |
| Clinique Saint-Aubin | 3 | 2 | 3 | 3 | 0,7 | Veille |
| Hébergeur HDS | 2 | 1 | 4 | 3 | 0,2 | Hors zone |

*Seuils retenus : zone de danger à partir de 4 ; zone de contrôle de 2 à 4 ; zone de veille de 0,5 à 2 ; hors zone en dessous de 0,5. Cotations proposées par l'IA, à valider avec la pilote et le RSSI externe.*

### 3.2 Scénarios stratégiques
| ID | Scénario | SR / OV | Chemin | ER | Gravité |
|---|---|---|---|---|---|
| **SS1** | Rançongiciel par l'accès VPN | SR1 / SR4 | Identifiants d'un radiologue volés (hameçonnage, ordinateur personnel infecté) ou faille du VPN du NAS → accès au LAN → chiffrement de l'hyperviseur, du NAS **et des sauvegardes locales** | ER1, ER2, ER5 | **G4** |
| **SS2** | Rançongiciel par l'infogéreur | SR1 | Compromission de l'infogéreur → utilisation de son accès permanent et du compte d'administration partagé → déploiement du rançongiciel sur tout le SI | ER1, ER2, ER3, ER5 | **G4** |
| **SS3** | Vol de données de santé et chantage | SR2 | Hameçonnage d'un compte Microsoft 365 → lecture des courriels, qui peuvent contenir des données de patients si l'usage détourné de la messagerie se confirme *(hypothèse C6)* → rebond vers le SI interne → exfiltration du PACS → menace de publication | ER3, ER6 | **G4** |
| **SS4** | Attaque par la télémaintenance | SR1 / SR4 | Compromission d'un accès de télémaintenance → modalité au système ancien → propagation dans le LAN non cloisonné | ER1, ER4 | **G4** |
| **SS5** | Fraude au faux RIB | SR3 | Compromission d'une boîte Microsoft 365 → courriel au comptable depuis la vraie boîte, ou usurpation d'un fournisseur → virement détourné | ER7 | **G2** |

---

## Atelier 4 — Scénarios opérationnels

### 4.1 Échelle de vraisemblance
La **vraisemblance** répond à une question simple : *« Aujourd'hui, avec ce que nous avons en place, est-ce que cette attaque a de bonnes chances de réussir contre nous ? »* Ce n'est pas une probabilité calculée, mais une appréciation partagée en atelier. Pour la coter, on se demande **ce dont l'attaquant aurait besoin** (compétences, temps, chance) et **ce qui l'arrêterait** chez nous.

| Niveau | En une phrase | Ce qu'il faut à l'attaquant | Ce qui l'arrête aujourd'hui | Exemple de la vie courante | Exemple CIM3V |
|---|---|---|---|---|---|
| **V4 — Quasi certain** | « Ça arrivera si rien ne change ; c'est peut-être déjà en cours. » | Rien de particulier : des outils automatiques, à la portée de n'importe quel attaquant | **Rien**, ou presque | Laisser sa voiture ouverte, clés sur le contact, dans une rue passante | Le VPN est visible depuis Internet et ne demande qu'un mot de passe : un mot de passe volé suffit |
| **V3 — Très vraisemblable** | « C'est une attaque courante, et nous sommes mal protégés contre elle. » | Un savoir-faire répandu et un peu d'effort (un courriel piégé bien fait, par exemple) | Un ou deux obstacles faciles à contourner | Une maison avec une porte fermée à clé, mais une fenêtre ouverte à l'arrière | Un courriel d'hameçonnage pour voler un mot de passe Microsoft 365, sans MFA confirmée |
| **V2 — Vraisemblable** | « C'est possible, mais il faut de la compétence ou un concours de circonstances. » | Une compétence particulière, de la patience, ou une opportunité (une faille chez un fournisseur, par exemple) | Plusieurs obstacles, dont certains sérieux | Un cambriolage qui suppose de connaître les horaires des occupants et de neutraliser une alarme | Passer par l'accès de télémaintenance d'un constructeur |
| **V1 — Peu vraisemblable** | « Ce serait surprenant : il faudrait beaucoup de moyens pour un gain incertain. » | Des moyens importants, une préparation longue, un ciblage spécifique de CIM3V | Des protections solides et nombreuses | Un casse dans une salle des coffres | *(Aucun scénario de CIM3V à ce niveau aujourd'hui ; c'est l'objectif après traitement pour certains)* |

> 💡 **Trois réflexes pour bien coter.**
> 1. **Cotez la situation d'aujourd'hui**, pas celle que vous aurez après les mesures. Le progrès se mesurera au risque résiduel.
> 2. **En cas d'hésitation entre deux niveaux, prenez le plus élevé** et notez pourquoi. L'atelier tranchera.
> 3. **Appuyez-vous sur des faits** : ce qui est exposé à Internet, les mots de passe sans MFA, les incidents passés (la tentative d'hameçonnage de 2025, par exemple), ce que l'on sait des attaques dans le secteur de la santé.

### 4.2 Modes opératoires
| SS | Connaître | Rentrer | Trouver | Exploiter | Facteurs aggravants actuels | Vraisemblance |
|---|---|---|---|---|---|---|
| SS1 | Balayage d'Internet : VPN Synology exposé | Mot de passe volé ou réutilisé, sans MFA ; ou vulnérabilité du NAS | Réseau à plat : hyperviseur, NAS, partages visibles | Chiffrement des VM et du NAS ; destruction des sauvegardes locales ; sauvegarde hors site jamais testée | VPN sans MFA, NAS multi-rôles, sauvegardes sur le même équipement | **V4** |
| SS2 | Ciblage des prestataires de PME de santé | Compromission du poste de l'infogéreur | Compte d'administration partagé, valable partout | Déploiement massif ; exfiltration préalable | Accès permanent, compte partagé, aucune traçabilité | **V3** |
| SS3 | Annuaires de professionnels, site web | Hameçonnage Microsoft 365, MFA non vérifiée | Recherche dans la boîte aux lettres (« compte rendu », « IRM ») ; rebond vers le SI interne | Exfiltration, chantage | MFA incertaine ; absence de règle d'usage de la messagerie ; données de santé possiblement présentes dans les boîtes *(hypothèse)* | **V3** |
| SS4 | Connaissance des solutions des constructeurs | Accès de télémaintenance compromis | Modalités sous des systèmes anciens | Propagation latérale ou sabotage de la modalité | Télémaintenance directe dans le LAN, aucun cloisonnement | **V2** |
| SS5 | Lecture des échanges avec les fournisseurs | Compromission d'une boîte (voir SS3) ou domaine ressemblant | Factures et échanges récurrents | Demande de changement de RIB | Pas de procédure de vérification des changements de RIB *(hypothèse)* | **V3** |

---

## Atelier 5 — Traitement du risque

### 5.1 Cartographie du risque initial
| Gravité \ Vraisemblance | V1 | V2 | V3 | V4 |
|---|---|---|---|---|
| **G4** | | SS4 | SS2, SS3 | **SS1** |
| G3 | | | | |
| G2 | | | SS5 | |
| G1 | | | | |

### 5.2 Critères d'acceptation des risques *(proposition, à valider par le président)*
| Zone | Règle |
|---|---|
| **Inacceptable** | G4 avec une vraisemblance supérieure ou égale à V2, ou G3 avec une vraisemblance supérieure ou égale à V3 : traitement obligatoire et prioritaire |
| **À réduire** | Autres risques G3 ou G4, et risques G2 avec une vraisemblance supérieure ou égale à V3 : traitement planifié |
| **Acceptable** | Le reste : accepté et suivi |

Résultat : **SS1, SS2, SS3 et SS4 sont inacceptables** ; SS5 est à réduire.

### 5.3 Mesures de traitement
| # | Mesure | Scénarios | ReCyF | ISO 27001 | Priorité |
|---|---|---|---|---|---|
| T1 | **MFA** sur tous les accès distants, Microsoft 365 et l'administration | SS1, SS2, SS3, SS5 | 8, 10, 11 | 5.17, 8.5 | **P1** (0-3 mois) |
| T2 | **Sauvegarde déconnectée ou immuable**, hors du NAS de production, et **test de restauration** trimestriel | SS1, SS2 | 13 | 8.13 | **P1** |
| T3 | **Comptes d'administration nominatifs**, retrait du compte partagé, journalisation | SS2 | 10, 11 | 5.16, 5.18, 8.2, 8.15 | **P1** |
| T4 | Interdiction des ordinateurs personnels ; accès des radiologues par le **bastion Guacamole** | SS1, SS3 | 8 | 6.7, 8.1 | **P1** |
| T5 | **Procédure de gestion des incidents** (notifications ANSSI, ARS, CNIL) et fiche réflexe rançongiciel | Tous | 12 | 5.24 à 5.26 | **P1** |
| T6 | **Règle d'usage de la messagerie** : aucune donnée de santé par Microsoft 365 ; envoi aux patients par le portail patient, aux professionnels par MSSanté ; sensibilisation ; vérification de l'hypothèse C6 | SS3 | 4, 2 | 5.10, 5.14, 6.3 | **P1** |
| T7 | Procédure de **vérification des changements de RIB** (contre-appel) | SS5 | 4 | 5.1 | **P1** |
| T8 | **Cloisonnement** : zones modalités, serveurs, postes, administration, vidéo ; sortie du VPN du NAS | SS1, SS4 | 7 | 8.20 à 8.22 | P2 (3-12 mois) |
| T9 | **Encadrement des prestataires** : clauses de sécurité, accès à la demande et tracés, charte de télémaintenance | SS2, SS4 | 3 | 5.19 à 5.22 | P2 |
| T10 | **Maintien en condition de sécurité** : correctifs mensuels, versions épinglées, veille sur les bulletins d'alerte | SS1, SS4 | 5 | 8.8 | P2 |
| T11 | **Plan de reprise** : second nœud ou capacité de reconstruction, procédure dégradée pour la téléradiologie | SS1, SS2 | 13, 14 | 5.29, 5.30, 8.14 | P2 |
| T12 | Exercice de crise rançongiciel annuel | SS1, SS2 | 14, 15 | 5.24 | P3 (12-24 mois) |

### 5.4 Risque résiduel visé (après le traitement)
| Scénario | Initial | Résiduel visé | Justification |
|---|---|---|---|
| SS1 | G4 / V4 | G3 / V2 | MFA, cloisonnement, sauvegarde déconnectée testée : l'attaque devient plus difficile et ses conséquences sont limitées (reprise en moins d'une semaine) |
| SS2 | G4 / V3 | G3 / V2 | Comptes nominatifs, accès tracés, MFA, sauvegarde déconnectée |
| SS3 | G4 / V3 | G3 / V2 | MFA, données de santé sorties de la messagerie, sensibilisation |
| SS4 | G4 / V2 | G4 / V1 | Cloisonnement des modalités, télémaintenance encadrée ; gravité inchangée (sécurité des patients) |
| SS5 | G2 / V3 | G2 / V1 | Procédure de contre-appel |

Les risques résiduels devront être **acceptés formellement par le président** en comité sécurité. Le détail des mesures, leurs responsables et leurs échéances seront repris dans le **plan de traitement** et la **déclaration d'applicabilité**.

## Validation

| Instance | Date | Décision |
|---|---|---|
| Comité sécurité (critères d'acceptation, plan de traitement, risques résiduels) | | ☐ Validé ☐ À revoir |
