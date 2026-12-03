# Déclaration d'applicabilité (SoA) — ISO/CEI 27001:2022, annexe A — CIM3V

| | |
|---|---|
| Référence | SMSI-10 |
| Version | 0.1 — 2026-12-03 |
| Statut | **Premier jet produit par l'IA**, à valider par le RSSI externe puis en comité sécurité |
| Rédaction | Pilote SMSI et RSSI externe, avec assistance IA |
| Classification | **Confidentiel** |
| Réexamen | Annuel, et après chaque mise à jour de l'analyse de risques |
| Exigence couverte | ISO 27001:2022 § 6.1.3 d) |

**Légende**
- **Justification de l'inclusion** : **R** = réduit un risque de l'analyse EBIOS RM (SMSI-08) ; **N** = exigé ou attendu par NIS2 / ReCyF ; **L** = autre obligation légale ou réglementaire (RGPD, code de la santé publique, HDS) ; **C** = engagement contractuel (clinique, CH, dépistage).
- **État** : ✅ en place · 🟡 partiel · ❌ absent.
- **Réf.** : objectif ReCyF (« Obj. n ») et action du plan de traitement (SMSI-11).
- Les intitulés sont une traduction de travail des titres de la norme.

**Bilan** : 93 mesures, **90 applicables**, 3 exclues (développement logiciel). État : 0 ✅, 27 🟡, 63 ❌.

---

## 5 — Mesures organisationnelles

| Mesure | Intitulé | Appl. | Justification | État | Réf. |
|---|---|---|---|---|---|
| 5.1 | Politiques de sécurité de l'information | Oui | N, R | 🟡 | Obj. 2 ; PT-02, PT-03 |
| 5.2 | Rôles et responsabilités en sécurité de l'information | Oui | N | 🟡 | Obj. 2 ; PT-02 |
| 5.3 | Séparation des tâches | Oui | R (SS2) | 🟡 | SMSI-05 B.3 ; PT-20 |
| 5.4 | Responsabilités de la direction | Oui | N (art. 20) | 🟡 | Obj. 2 ; PT-02 |
| 5.5 | Contacts avec les autorités | Oui | N, L | 🟡 | SMSI-05 B.5 ; PT-21 |
| 5.6 | Contacts avec des groupes d'intérêt spécifiques | Oui | N | ❌ | CERT Santé, GRADeS ; PT-11 |
| 5.7 | Renseignement sur les menaces | Oui | R | ❌ | Obj. 5 ; PT-11 |
| 5.8 | Sécurité de l'information dans la gestion de projet | Oui | R | ❌ | Nouveaux équipements, déploiement du PACS ; PT-27 |
| 5.9 | Inventaire des informations et des autres actifs associés | Oui | N | 🟡 | Obj. 1, 5 ; SMSI-06, 07 ; PT-01, PT-10 |
| 5.10 | Utilisation correcte des informations et des actifs | Oui | N, R (SS3) | ❌ | Obj. 4 ; charte, usage de la messagerie ; PT-07 |
| 5.11 | Restitution des actifs | Oui | N | ❌ | Obj. 4 ; PT-09 |
| 5.12 | Classification des informations | Oui | R, L | ❌ | Données de santé ; PT-03 |
| 5.13 | Marquage des informations | Oui | R | ❌ | Marquage des documents confidentiels ; PT-03 |
| 5.14 | Transfert des informations | Oui | R (SS3), L | ❌ | MSSanté, portail patient ; PT-07 |
| 5.15 | Contrôle d'accès | Oui | N | ❌ | Obj. 2 (politique minimale), 10 ; PT-03 |
| 5.16 | Gestion des identités | Oui | N, R | 🟡 | Obj. 10 ; PT-18 |
| 5.17 | Informations d'authentification | Oui | N, R | ❌ | Obj. 10 ; PT-18 |
| 5.18 | Droits d'accès | Oui | N | ❌ | Obj. 10 ; PT-19 |
| 5.19 | Sécurité de l'information dans les relations avec les fournisseurs | Oui | N, R (SS2, SS4) | 🟡 | Obj. 3 ; PT-05, PT-06 |
| 5.20 | Sécurité dans les accords avec les fournisseurs | Oui | N, R | ❌ | Obj. 3 ; PT-06 |
| 5.21 | Sécurité dans la chaîne d'approvisionnement des TIC | Oui | N | ❌ | Obj. 3 ; constructeurs ; PT-06, PT-17 |
| 5.22 | Surveillance, revue et gestion des changements des services des fournisseurs | Oui | N | ❌ | Obj. 3 ; PT-06 |
| 5.23 | Sécurité de l'information dans l'utilisation de services en nuage | Oui | R, L | ❌ | Microsoft 365, hébergeur HDS ; PT-06 |
| 5.24 | Planification et préparation de la gestion des incidents | Oui | N (art. 23), R | ❌ | Obj. 12 ; PT-21 |
| 5.25 | Évaluation des événements et prise de décision | Oui | N | ❌ | Obj. 12 ; PT-21 |
| 5.26 | Réponse aux incidents | Oui | N, R | ❌ | Obj. 12, 14 ; PT-21, PT-25 |
| 5.27 | Tirer des enseignements des incidents | Oui | N | ❌ | Obj. 14 ; PT-21 |
| 5.28 | Collecte des preuves | Oui | N | ❌ | Obj. 12 ; PT-22 |
| 5.29 | Sécurité de l'information durant une perturbation | Oui | N, R | ❌ | Obj. 13, 14 ; PT-24, PT-25 |
| 5.30 | Préparation des TIC pour la continuité d'activité | Oui | N, R, C | ❌ | Obj. 13 ; téléradiologie ; PT-24 |
| 5.31 | Exigences légales, réglementaires et contractuelles | Oui | L | 🟡 | SMSI-01, SMSI-04 ; PT-04 |
| 5.32 | Droits de propriété intellectuelle | Oui | L | ❌ | Licences logicielles ; PT-10 |
| 5.33 | Protection des enregistrements | Oui | L | ❌ | Conservation du dossier médical (20 ans) ; PT-23 |
| 5.34 | Vie privée et protection des données à caractère personnel | Oui | L | ❌ | RGPD : DPO non désigné, registre non tenu ; PT-28 |
| 5.35 | Revue indépendante de la sécurité de l'information | Oui | N | ❌ | Audit interne ; PT-29 |
| 5.36 | Conformité aux politiques, règles et normes de sécurité | Oui | N | 🟡 | Obj. 2 (revue des mesures) ; SMSI-09 ; PT-04 |
| 5.37 | Procédures d'exploitation documentées | Oui | R | ❌ | Sauvegardes, mises à jour, comptes ; PT-11, PT-23 |

## 6 — Mesures liées aux personnes

| Mesure | Intitulé | Appl. | Justification | État | Réf. |
|---|---|---|---|---|---|
| 6.1 | Sélection des candidats | Oui | L, R | 🟡 | Vérification des diplômes et inscriptions à l'Ordre (soignants) ; rien pour les fonctions techniques ; PT-09 |
| 6.2 | Termes et conditions du contrat de travail | Oui | N | ❌ | Obj. 4 ; PT-07 |
| 6.3 | Sensibilisation, enseignement et formation | Oui | N (art. 20, 21.2.g), R | ❌ | Obj. 4, 15 ; PT-08 |
| 6.4 | Processus disciplinaire | Oui | N | 🟡 | Règlement intérieur ; à relier à la charte ; PT-07 |
| 6.5 | Responsabilités après la fin ou le changement d'un emploi | Oui | N | ❌ | Obj. 4 ; PT-09 |
| 6.6 | Accords de confidentialité ou de non-divulgation | Oui | L, N | 🟡 | Secret médical ; prestataires sans engagement ; PT-06, PT-07 |
| 6.7 | Travail à distance | Oui | R (SS1, SS3) | ❌ | Télé-interprétation ; PT-16 |
| 6.8 | Déclaration des événements de sécurité de l'information | Oui | N | ❌ | Obj. 12 ; PT-21 |

## 7 — Mesures physiques

| Mesure | Intitulé | Appl. | Justification | État | Réf. |
|---|---|---|---|---|---|
| 7.1 | Périmètres de sécurité physique | Oui | N | 🟡 | Obj. 6 ; PT-12 |
| 7.2 | Entrées physiques | Oui | N | 🟡 | Obj. 6 ; PT-12 |
| 7.3 | Sécurisation des bureaux, des salles et des installations | Oui | N | 🟡 | Local technique ; PT-12 |
| 7.4 | Surveillance de la sécurité physique | Oui | N | 🟡 | Vidéosurveillance en place ; information des salariés à faire ; PT-12 |
| 7.5 | Protection contre les menaces physiques et environnementales | Oui | R (ER1) | ❌ | Local technique : incendie, dégât des eaux, climatisation *à vérifier* ; PT-12 |
| 7.6 | Travail dans les zones sécurisées | Oui | N | ❌ | Obj. 6 (accompagnement des externes) ; PT-12 |
| 7.7 | Bureau propre et écran vide | Oui | L (secret médical) | ❌ | Accueil, salles d'interprétation ; PT-07 |
| 7.8 | Emplacement et protection du matériel | Oui | R | 🟡 | Écrans de l'accueil visibles du public *(hypothèse)* ; PT-12 |
| 7.9 | Sécurité des actifs hors des locaux | Oui | R | ❌ | Consoles à domicile ; PT-16 |
| 7.10 | Supports de stockage | Oui | R, L | ❌ | CD et clés USB des patients ; disques ; PT-15 |
| 7.11 | Services généraux (électricité, climatisation) | Oui | R (ER1) | ❌ | Onduleur *à vérifier* ; PT-12 |
| 7.12 | Sécurité du câblage | Oui | R | ❌ | Antenne, câblage inter-salles ; PT-12 |
| 7.13 | Maintenance du matériel | Oui | R (SS4) | 🟡 | Contrats des constructeurs ; maintenance de l'infrastructure informatique non formalisée ; PT-06 |
| 7.14 | Élimination ou recyclage sécurisés du matériel | Oui | L | ❌ | Disques des modalités et des postes réformés ; PT-10 |

## 8 — Mesures technologiques

| Mesure | Intitulé | Appl. | Justification | État | Réf. |
|---|---|---|---|---|---|
| 8.1 | Terminaux des utilisateurs | Oui | N, R | ❌ | Obj. 9 ; ordinateurs personnels ; PT-16 |
| 8.2 | Droits d'accès privilégiés | Oui | N, R (SS2) | ❌ | Obj. 11 ; PT-20 |
| 8.3 | Restriction d'accès aux informations | Oui | N, L | ❌ | Obj. 10 ; partages du NAS, PACS ; PT-19 |
| 8.4 | Accès au code source | Oui | R | 🟡 | Scripts et configurations dans la forge Gitea ; accès à restreindre ; PT-19 |
| 8.5 | Authentification sécurisée | Oui | N, R | ❌ | Obj. 8, 10 ; MFA (T1) ; PT-16 |
| 8.6 | Dimensionnement | Oui | R | 🟡 | Ressources de l'hyperviseur partagées avec un service non référencé ; PT-30 |
| 8.7 | Protection contre les programmes malveillants | Oui | N | 🟡 | Obj. 9 ; filtrage DNS ; antivirus à vérifier ; PT-15 |
| 8.8 | Gestion des vulnérabilités techniques | Oui | N, R | 🟡 | Obj. 5 ; PT-11, PT-17 |
| 8.9 | Gestion des configurations | Oui | R | ❌ | Versions épinglées, configurations versionnées dans Gitea ; PT-11 |
| 8.10 | Suppression des informations | Oui | L | ❌ | Durées de conservation RGPD et CSP ; PT-28 |
| 8.11 | Masquage des données | Oui | L | ❌ | Anonymisation des images utilisées hors soin (enseignement, tests) ; PT-28 |
| 8.12 | Prévention de la fuite de données | Oui | R (SS3, ER6) | ❌ | Usage de la messagerie (hypothèse C6) ; PT-07 |
| 8.13 | Sauvegarde des informations | Oui | N, R | 🟡 | Obj. 13 ; PT-23 |
| 8.14 | Redondance des moyens de traitement de l'information | Oui | R (ER1, ER2), C | ❌ | Hyperviseur unique ; PT-24 |
| 8.15 | Journalisation | Oui | N, R, L | ❌ | Obj. 12 ; traçabilité des accès aux données de santé ; PT-22 |
| 8.16 | Activités de surveillance | Oui | R | ❌ | Alertes de base (connexions VPN, échecs d'authentification) ; PT-22 |
| 8.17 | Synchronisation des horloges | Oui | N (preuves) | ❌ | Nécessaire pour exploiter les journaux ; PT-22 |
| 8.18 | Utilisation de programmes utilitaires à privilèges | Oui | R | ❌ | Portainer, consoles d'administration ; PT-20 |
| 8.19 | Installation de logiciels sur des systèmes en exploitation | Oui | R | ❌ | Service non référencé sur l'hyperviseur (K7) ; PT-30 |
| 8.20 | Sécurité des réseaux | Oui | N, R | ❌ | Obj. 7 ; PT-13, PT-14 |
| 8.21 | Sécurité des services réseau | Oui | N | 🟡 | Contrats d'accès Internet et de VPN ; DNS filtrant ; PT-13 |
| 8.22 | Cloisonnement des réseaux | Oui | N, R (SS1, SS4) | 🟡 | Obj. 7 ; sous-réseaux existants, LAN non cloisonné ; PT-13 |
| 8.23 | Filtrage web | Oui | R | 🟡 | Filtrage DNS (Pi-hole) ; PT-15 |
| 8.24 | Utilisation de la cryptographie | Oui | N | ❌ | Obj. 2 (politique de chiffrement) ; PT-03 |
| 8.25 | Cycle de vie de développement sécurisé | **Non** | — | — | **Exclue** : CIM3V ne développe pas de logiciel. Les logiciels acquis sont couverts par 5.8, 5.19 à 5.23 et 8.29 |
| 8.26 | Exigences de sécurité des applications | Oui | R | ❌ | Exigences lors de l'acquisition (RIS, PACS, portail) ; PT-27 |
| 8.27 | Principes d'ingénierie et d'architecture des systèmes sécurisés | Oui | N, R | ❌ | Obj. 7 ; PT-13 |
| 8.28 | Codage sécurisé | **Non** | — | — | **Exclue** : pas de développement. Les scripts d'exploitation sont relus avant usage (8.32) |
| 8.29 | Tests de sécurité dans le développement et l'acceptation | Oui | R | ❌ | Recette de sécurité des nouveaux systèmes et des mises à jour ; PT-27 |
| 8.30 | Développement externalisé | **Non** | — | — | **Exclue** : aucun développement spécifique sous-traité. Les achats de logiciels relèvent de 5.19 à 5.23 |
| 8.31 | Séparation des environnements de développement, de test et de production | Oui | R | ❌ | Tester les mises à jour du PACS et du RIS hors production ; PT-11 |
| 8.32 | Gestion des changements | Oui | R | ❌ | Mises à jour, installations (K7) ; PT-11, PT-30 |
| 8.33 | Informations de test | Oui | L | ❌ | Aucune donnée réelle de patient en test ; PT-28 |
| 8.34 | Protection des systèmes d'information pendant les audits | Oui | R | ❌ | Encadrement des tests d'intrusion ; PT-29 |

## Validation

| Rôle | Nom | Date | Décision |
|---|---|---|---|
| RSSI externe | | | ☐ Validé ☐ À revoir |
| Président (approbation, avec le plan de traitement) | | | ☐ Validé ☐ À revoir |
