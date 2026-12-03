# Analyse de conformité au référentiel ReCyF — CIM3V

| | |
|---|---|
| Référence | SMSI-09 |
| Version | 0.1 — 2026-12-03 |
| Statut | **Premier jet produit par l'IA** à partir de SMSI-01 à 08, à vérifier avec l'infogéreur et à valider en comité sécurité |
| Rédaction | Pilote SMSI et RSSI externe, avec assistance IA |
| Classification | **Confidentiel** |
| Référentiel | ANSSI, ReCyF v2.5 du 17/03/2026 (document de travail), objectifs 1 à 15, **moyens acceptables de conformité attendus d'une entité importante (EI)** |
| Réexamen | Annuel, et à chaque nouvelle version de ReCyF ou à la publication des décrets |
| Exigences couvertes | ReCyF obj. 2, mesures 2.C.1 à 2.C.3 (analyse de conformité, écarts, plan d'action) ; ISO 27001:2022 § 9.1, 10.2 |

**Méthode**
- Seuls les moyens acceptables **attendus d'une EI** sont évalués. Les mesures réservées aux entités essentielles (EE) sont signalées lorsqu'elles sont retenues volontairement à l'issue de l'analyse de risques.
- ReCyF demande une analyse **par système d'information** (2.C.1). Les SI de CIM3V partagent la même infrastructure (NAS, hyperviseur, réseau) : l'analyse est donc **commune**, et les particularités d'un SI sont signalées dans la colonne « Constat ».
- Statuts : ✅ conforme · 🟡 partiel · ❌ non conforme · ❔ à évaluer.
- Le texte de ReCyF a été extrait du PDF. Pour quelques mesures, la mise en page rend l'attribution « EI » ou « EE » ambiguë : elles sont marquées ⚠ et **doivent être vérifiées sur le PDF**.
- La colonne « Action » renvoie au plan de traitement (SMSI-11).

---

## Synthèse

| Objectif | Mesures EI | ✅ | 🟡 | ❌ | ❔ |
|---|---|---|---|---|---|
| 1 Recensement | 3 | 0 | 2 | 1 | 0 |
| 2 Gouvernance | 10 | 0 | 5 | 5 | 0 |
| 3 Écosystème | 4 | 0 | 1 | 3 | 0 |
| 4 Ressources humaines | 5 | 0 | 0 | 5 | 0 |
| 5 Maîtrise des SI | 8 | 0 | 3 | 4 | 1 |
| 6 Accès physiques | 2 | 0 | 1 | 0 | 1 |
| 7 Architecture | 6 | 0 | 1 | 5 | 0 |
| 8 Accès distants | 2 | 0 | 1 | 1 | 0 |
| 9 Codes malveillants | 5 | 0 | 2 | 2 | 1 |
| 10 Identités et accès | 16 | 1 | 4 | 9 | 2 |
| 11 Administration | 5 | 0 | 1 | 4 | 0 |
| 12 Incidents | 2 | 0 | 0 | 2 | 0 |
| 13 Continuité | 4 | 0 | 2 | 2 | 0 |
| 14 Crises | 4 | 0 | 0 | 4 | 0 |
| 15 Exercices | 1 | 0 | 0 | 1 | 0 |
| **Total** | **77** | **1** | **23** | **48** | **5** |

> **Lecture** : CIM3V part de très loin, ce qui est fréquent pour une PME qui n'a jamais formalisé sa sécurité. Beaucoup d'écarts se corrigent cependant **par de la documentation et de l'organisation** (charte, procédures, revues, listes), donc à faible coût. Les chantiers techniques lourds se concentrent sur l'architecture (objectif 7), l'administration (11) et la continuité (13).

---

## Objectif 1 — Recensement des SI

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 1.1 | Lister toutes les activités et tous les services, avec un responsable et les SI qui les supportent | 🟡 | SMSI-06 rédigé ; responsables proposés, non validés | PT-01 |
| 1.2 | Préciser et justifier les SI exclus | 🟡 | Aucune exclusion, justifiée (SMSI-06 § 4) ; à valider | PT-01 |
| 1.3 | Valider et réexaminer la liste chaque année | ❌ | Jamais validée | PT-01 |

## Objectif 2 — Gouvernance

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 2.A.1 | Le dirigeant est responsable de la sécurité numérique et du suivi de la conformité | 🟡 | Lettre d'engagement rédigée (SMSI-03), non signée | PT-02 |
| 2.A.3 | Organisation adaptée (responsable, RACI, comitologie) | 🟡 | SMSI-05 partie B rédigée ; comité non installé | PT-02 |
| 2.B.1 | Définir et mettre en œuvre une PSSI | 🟡 | SMSI-05 rédigée, non diffusée | PT-02 |
| 2.B.2 | Contenu minimal de la PSSI | 🟡 | Respecté dans le brouillon | PT-02 |
| 2.B.3 | PSSI approuvée par le dirigeant | ❌ | Non approuvée | PT-02 |
| 2.B.4 | PSSI revue au moins annuellement | ❌ | Pas encore de cycle de revue | PT-02 |
| 2.B.5 | Politiques thématiques minimales : chiffrement, accès physique et logique, revue des mesures, gestion des comptes | ❌ | Aucune rédigée | PT-03 |
| 2.C.1 | Analyse de conformité par SI | 🟡 | Le présent document | PT-04 |
| 2.C.2 | Identifier les écarts | ❌ | Identifiés ici ; à valider | PT-04 |
| 2.C.3 | Plan d'action avec échéances et responsables | ❌ | SMSI-11 rédigé ; à valider | PT-04 |

## Objectif 3 — Maîtrise de l'écosystème

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 3.A.1 | Cartographie de l'écosystème : prestataires et interconnexions | 🟡 | SMSI-07 § 1 rédigé | PT-05 |
| 3.A.2 | Un point de contact par entrée | ❌ | Aucun renseigné | PT-05 |
| 3.B.1 | S'assurer contractuellement que les prestations respectent les obligations (risques, notification des incidents) | ❌ | Aucune clause de sécurité dans les contrats | PT-06 |
| 3.B.2 | Vérifier périodiquement la conformité des prestations | ❌ | Aucun suivi | PT-06 |

## Objectif 4 — Ressources humaines ⚠

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 4.1 | Charte d'usage des SI, opposable à chaque utilisateur | ❌ | Charte de 2017, non diffusée, sans valeur opposable | PT-07 |
| 4.x | Programme de sensibilisation de tous les utilisateurs, tout au long de leur présence | ❌ | Aucune sensibilisation | PT-08 |
| 4.x | Clauses de sécurité dans les contrats de travail (confidentialité) ⚠ | ❌ | *À vérifier* dans les contrats ; le secret médical couvre les soignants, mais pas forcément les données techniques | PT-07 |
| 4.x | Processus d'arrivée, de départ et de changement de fonction (règles, accès, restitution, désactivation) | ❌ | Rien de formalisé | PT-09 |
| 4.x | Formation sécurité des fonctions à responsabilité numérique | ❌ | Aucune (pilote, direction) | PT-08 |

## Objectif 5 — Maîtrise des SI

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 5.A.1 | Cartographie permettant de réagir à un bulletin d'alerte et à un incident | 🟡 | SMSI-07 ; versions connues en partie | PT-10 |
| 5.B.2 | Bases antivirales et signatures à jour | ❔ | Antivirus des postes à vérifier | PT-15 |
| 5.B.3 | Veille sur les vulnérabilités (CERT-FR, éditeurs) | ❌ | Aucune veille | PT-11 |
| 5.B.4 | Correctifs sans retard injustifié sur les ressources exposées et les postes | 🟡 | Hyperviseur à jour ; hôte Docker en retard ; NAS et box non vérifiés | PT-11 |
| 5.B.6 | Mesures d'atténuation si un correctif est impossible | ❌ | Modalités non mises à jour, sans mesure compensatoire | PT-17 |
| 5.B.7 | Versions supportées par les éditeurs, y compris les logiciels embarqués | ❌ | Modalités sous des systèmes anciens *(à confirmer auprès des constructeurs)* | PT-17 |
| 5.B.8 | Téléchargement depuis les sources officielles | 🟡 | Images Docker officielles ; pratique non formalisée | PT-11 |
| 5.B.9 | Mesures si une version obsolète doit être conservée | ❌ | Idem 5.B.6 | PT-17 |

## Objectif 6 — Accès physiques

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 6.1 | Limiter l'accès des personnes non autorisées aux locaux, salles serveurs, locaux techniques | ❔ | La baie est dans un local technique ; fermeture et gestion des clés inconnues | PT-12 |
| 6.4 | Personnes externes accompagnées ou autorisées dans les locaux techniques | 🟡 | Vidéosurveillance de l'entrée du local ; pas de registre | PT-12 |

## Objectif 7 — Architecture

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 7.A.1 | Cloisonner les SI vis-à-vis des SI tiers | 🟡 | Box et NAS séparent d'Internet ; télémaintenance directement dans le LAN | PT-13 |
| 7.A.7 | Seules les interconnexions nécessaires | ❌ | Interconnexions non revues | PT-13 |
| 7.B.1 | Documenter les communications nécessaires | ❌ | Aucune matrice des flux | PT-13 |
| 7.B.3 | Filtrage : seules les communications identifiées sont autorisées, le reste est bloqué | ❌ | Règles non documentées, routage entre sous-réseaux inconnu | PT-13 |
| 7.B.4 | Filtrage par **un ou plusieurs pare-feux dédiés** entre les SI et les SI tiers | ❌ | Le filtrage repose sur la box et sur le pare-feu **intégré au NAS**, qui n'est **pas dédié** | PT-14 |
| 7.B.5 | Revue annuelle des règles de filtrage | ❌ | Jamais faite | PT-13 |

## Objectif 8 — Accès distants

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 8.1 | Accès distants chiffrés selon les recommandations de l'ANSSI | 🟡 | VPN chiffré ; protocole et configuration à vérifier ; télémaintenance non maîtrisée | PT-16 |
| 8.2 | Authentification conforme à l'objectif 10 | ❌ | Compte partagé de l'infogéreur ; ordinateurs personnels | PT-16 |
| *8.3 (EE)* | *MFA sur les accès distants* | *Retenu volontairement* | *Non attendu d'une EI, mais **priorité 1 de l'analyse de risques** (T1)* | PT-16 |

## Objectif 9 — Codes malveillants

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 9.1 | Définir les terminaux autorisés (l'usage d'équipements personnels est possible s'il est défini) | ❌ | Non défini ; ordinateurs personnels utilisés de fait | PT-16 |
| 9.3 | Empêcher la connexion des autres terminaux | ❌ | Aucun contrôle | PT-16 |
| 9.5 | Seuls les supports amovibles nécessaires sont autorisés | ❔ | Pratique inconnue (supports DICOM des patients, clés USB) | PT-15 |
| 9.6 | Antivirus ou EDR sur les ressources traitant des données externes | 🟡 | Filtrage DNS en place ; antivirus des postes à vérifier ; protection de la messagerie à vérifier | PT-15 |
| 9.7 | Analyse des données externes à la réception (pièces jointes, clés USB) | 🟡 | Protection de base de Microsoft 365 *(hypothèse)* ; rien pour les CD/DVD et clés USB des patients | PT-15 |

## Objectif 10 — Identités et accès

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 10.A.1 | Comptes individuels | 🟡 | Annuaire du NAS ; compte d'administration partagé | PT-18 |
| 10.A.2 | Un compte n'est utilisé que par son titulaire | ❔ | Partage de sessions sur les postes de l'accueil *(hypothèse)* | PT-18 |
| 10.A.3 | Comptes partagés : mesures de réduction du risque et traçabilité | ❌ | Compte d'administration partagé, sans traçabilité | PT-18 |
| 10.A.4 | Pas de compte pour la simple diffusion d'informations publiques | ✅ | Sans objet (aucun site public hébergé) | — |
| 10.A.5 | Désactiver les comptes inutiles dans les délais | ❌ | Pas de processus | PT-09 |
| 10.A.6 | Revue annuelle des comptes | ❌ | Jamais faite | PT-19 |
| 10.B.1 | Authentification par au moins un élément secret | 🟡 | Oui, sauf les modalités et les consoles des constructeurs *(à vérifier)* | PT-18 |
| 10.B.2 | Changer les secrets par défaut avant la mise en service | ❔ | Inconnu pour la box, les caméras, les switchs, les modalités | PT-18 |
| 10.B.3 | Renouveler le secret d'un compte partagé au départ d'un utilisateur | ❌ | Jamais fait | PT-18 |
| 10.B.4 | Secret connu des seuls utilisateurs autorisés (coffre-fort de mots de passe) | ❌ | Aucun coffre-fort | PT-18 |
| 10.B.5 | Facteurs d'authentification conformes aux recommandations de l'ANSSI | ❌ | Pas de politique de mots de passe | PT-03 |
| 10.B.6 | Mesures si un secret ne peut pas être modifié | 🟡 | Cas des modalités à traiter | PT-17 |
| 10.C.1 | Droits attribués seulement aux comptes authentifiés | 🟡 | Partages du NAS *à vérifier* | PT-19 |
| 10.C.2 | Droits limités aux ressources nécessaires | ❌ | Pas de gestion des droits par profil | PT-19 |
| 10.C.3 | Pour chaque ressource, droits limités aux seuls ayants besoin | ❌ | Idem | PT-19 |
| 10.C.4 | Revue annuelle des droits | ❌ | Jamais faite | PT-19 |

## Objectif 11 — Administration

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 11.A.1 | Administration exclusivement depuis des comptes d'administration dédiés | ❌ | Compte unique partagé ; utilisateurs administrateurs de leur poste *(hypothèse)* | PT-20 |
| 11.A.2 | Comptes d'administration utilisés par les seuls administrateurs | ❌ | Partagé entre l'infogéreur et le cadre technique | PT-20 |
| 11.A.3 | Comptes d'administration conformes à l'objectif 10 | ❌ | Idem | PT-20 |
| 11.A.5 | Mesures compensatoires si l'administration ne peut pas se faire depuis un compte dédié | 🟡 | Cas des équipements des constructeurs à traiter | PT-17 |
| 11.B.1 | Correctifs sans retard injustifié sur les annuaires | ❌ | Annuaire hébergé sur le NAS ; mises à jour de DSM non suivies | PT-11 |

## Objectif 12 — Incidents ⚠

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 12.3 | Analyser et qualifier les événements remontés, identifier les incidents | ❌ | Aucun mécanisme ; la tentative d'hameçonnage de 2025 n'a pas été qualifiée | PT-21 |
| 12.6 ⚠ | Conserver les relevés techniques utilisables comme preuves | ❌ | Aucune journalisation centralisée | PT-22 |
| *12.1 (EE)* | *Procédure de traitement des incidents* | *Retenu volontairement* | *Indispensable pour respecter les délais de notification NIS2 (art. 23), qui valent pour toutes les entités* | PT-21 |

## Objectif 13 — Continuité

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 13.1 | Procédures de sauvegarde et de restauration | 🟡 | Sauvegardes sur le NAS et hors site ; procédures non écrites | PT-23 |
| 13.2 | Tests de restauration au moins une fois par an | ❌ | Jamais testée | PT-23 |
| 13.3 | Sauvegardes protégées d'un incident (hors ligne contre le rançongiciel) | ❌ | Sauvegarde locale sur le NAS exposé ; copie hors site non vérifiée | PT-23 |
| 13.5 | Sauvegardes dimensionnées selon les besoins de disponibilité | 🟡 | Besoins cotés (SMSI-06) ; dimensionnement non vérifié | PT-24 |

## Objectif 14 — Crises

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 14.1 | Procédure de gestion de crise | ❌ | Aucune | PT-25 |
| 14.2 | Liste **imprimée** des personnes mobilisables et de leurs coordonnées | ❌ | Aucune | PT-25 |
| 14.3 | Liste accessible dans un format adapté (papier si le SI est indisponible) | ❌ | Aucune | PT-25 |
| 14.4 | Annuaire des parties prenantes externes utiles en crise | ❌ | Aucun (à tirer de SMSI-07) | PT-25 |

## Objectif 15 — Exercices

| Mesure | Exigence (résumé) | Statut | Constat | Action |
|---|---|---|---|---|
| 15.1 | Sensibilisation et au moins un exercice sur table, à une fréquence définie | ❌ | Aucun | PT-26 |

---

## Constats remarquables pour le guide
1. **L'authentification multifacteur n'est pas attendue d'une entité importante** dans les moyens acceptables de ReCyF v2.5 : la mesure 8.3 est réservée aux entités essentielles. C'est pourtant la mesure la plus efficace contre les scénarios SS1, SS2 et SS3. **L'analyse de risques la rend prioritaire**, et NIS2 la cite explicitement (art. 21.2.j).
2. **Le pare-feu doit être dédié (7.B.4).** Le pare-feu intégré à un NAS ne suffit pas : il faut un équipement ou une machine virtuelle dédiés au filtrage.
3. **L'usage d'équipements personnels est admis pour une EI (9.1)**, à condition d'être défini et contrôlé. CIM3V choisit pourtant de l'encadrer strictement, par le bastion et sans données locales, en raison des données de santé.
4. **La procédure de traitement des incidents (12.1) n'est attendue que des EE**, mais l'obligation de notification sous 24 h (art. 23 de NIS2) s'applique à toutes les entités. Elle est donc indispensable en pratique.

## Validation

| Instance | Date | Décision |
|---|---|---|
| Comité sécurité | | ☐ Validé ☐ À revoir |
