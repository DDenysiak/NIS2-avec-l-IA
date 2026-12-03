# Plan de traitement des risques et de mise en conformité — CIM3V

| | |
|---|---|
| Référence | SMSI-11 |
| Version | 0.1 — 2026-12-03 |
| Statut | **Premier jet produit par l'IA**, à arbitrer en comité sécurité (priorités, budget, responsables) |
| Rédaction | Pilote SMSI et RSSI externe, avec assistance IA |
| Classification | **Confidentiel** |
| Suivi | Avancement revu à **chaque comité sécurité trimestriel** ; plan révisé chaque année |
| Exigences couvertes | ISO 27001:2022 § 6.1.3 e) et f), 6.2, 8.3 ; ReCyF 2.C.3 (plan d'action avec échéances et responsables) ; EBIOS RM atelier 5 (plan de traitement du risque) |

**Sources des actions** : les mesures **T1 à T12** de l'analyse de risques (SMSI-08), les **écarts ReCyF** (SMSI-09), les mesures de la **SoA** (SMSI-10) et les actions déjà décidées (SMSI-01, SMSI-04).

**Priorités** (hypothèse : approbation du plan en janvier 2027)
- **P1, d'ici fin mars 2027** : risques inacceptables et obligations immédiates.
- **P2, d'ici fin décembre 2027** : conformité ReCyF et réduction des risques restants.
- **P3, au cours de 2028** : amélioration continue et premier cycle complet du SMSI.

> Les mesures de priorité P1 avancent le jalon J4 (« mesures urgentes ») de la note de cadrage, initialement prévu en septembre 2027. Ce choix découle de l'analyse de risques : le scénario SS1 est coté G4 / V4.

**Budget** : estimations indicatives *(hypothèses)*, hors temps interne, à confirmer par des devis.

---

## 1. Actions

### Priorité P1 — d'ici fin mars 2027

| ID | Action | Origine | ReCyF | Responsable | Échéance | Budget |
|---|---|---|---|---|---|---|
| PT-01 | Valider en comité la liste des activités et des SI, les responsables et les cotations D/I/C/T | ReCyF 1.1 à 1.3 | 1 | Pilote | Comité de janvier 2027 | — |
| PT-02 | Signer la lettre d'engagement, approuver la PSSI, installer le comité sécurité, planifier la revue annuelle | ReCyF 2.A, 2.B | 2 | Président | Janvier 2027 | — |
| PT-04 | Valider l'analyse de conformité et ce plan, en suivre l'avancement chaque trimestre ; veille sur la loi Résilience et ses décrets | ReCyF 2.C ; SMSI-01 A1-5 | 2 | Pilote | Janvier 2027, puis chaque trimestre | — |
| PT-05 | Renseigner un point de contact pour chaque prestataire et chaque interconnexion | ReCyF 3.A.2 | 3 | Pilote | Février 2027 | — |
| PT-07 | Charte d'usage opposable : règles de la messagerie (**aucune donnée de santé par Microsoft 365**, envoi aux patients par le portail et aux professionnels par MSSanté), bureau propre, supports amovibles, sanctions ; clauses de confidentialité dans les contrats de travail ; **vérifier l'hypothèse C6** | T6 ; ReCyF 4 | 4 | Pilote | Mars 2027 | — |
| PT-08 | Sensibiliser tout le personnel (hameçonnage, signalement, messagerie) ; former la direction (art. 20 NIS2) et la pilote | T6 ; ReCyF 4, 15 | 4 | Pilote, RSSI externe | 1re session en mars 2027, puis chaque année | 3 à 5 k€ |
| PT-11 | Maintien en condition de sécurité : veille CERT-FR, correctifs mensuels (hyperviseur, LXC, **NAS et annuaire**, box), versions épinglées, configurations versionnées dans Gitea | T10 ; ReCyF 5.B, 11.B.1 | 5, 11 | Infogéreur (contrôle : RSSI) | Démarrage en février 2027 | Temps de l'infogéreur |
| PT-16 | Accès distants : **MFA** sur le VPN ou le bastion, sur Microsoft 365 et sur l'administration ; **bastion Guacamole** pour les radiologues ; définition des terminaux autorisés ; **fin des accès depuis des ordinateurs personnels** hors bastion ; chiffrement des disques des consoles à domicile | T1, T4 ; ReCyF 8, 9.1, 9.3 | 8, 9 | Infogéreur | Mars 2027 | 2 à 5 k€ |
| PT-18 | Fin des comptes partagés, comptes nominatifs, changement des secrets par défaut (box, caméras, switchs), coffre-fort de mots de passe | T3 ; ReCyF 10.A, 10.B | 10 | Infogéreur | Mars 2027 | 0,5 à 1 k€ / an |
| PT-20 | Comptes d'administration dédiés et nominatifs ; utilisateurs sans droits d'administration sur leur poste ; liste des comptes d'administration ; accès à Portainer restreint | T3 ; ReCyF 11.A | 11 | Infogéreur | Mars 2027 | — |
| PT-21 | Procédure de gestion des incidents : signalement interne, qualification, **notifications** (ANSSI 24 h / 72 h / 1 mois ; ARS et CERT Santé ; CNIL 72 h), fiche réflexe rançongiciel | T5 ; ReCyF 12 ; SMSI-01 A1-6 | 12 | Pilote, RSSI externe | Mars 2027 | — |
| PT-23 | Sauvegarde **déconnectée ou immuable**, hors du NAS de production ; procédures écrites ; **test de restauration** trimestriel ; vérification de la copie chez l'hébergeur HDS | T2 ; ReCyF 13.1 à 13.3 | 13 | Infogéreur | Mars 2027 | 3 à 8 k€ |
| PT-30 | Traiter l'informatique fantôme : retrait ou déplacement du service Immich ; règle « aucune installation sans validation de la pilote » | K7 ; SoA 8.19, 8.32 | 5 | Comité, infogéreur | Février 2027 | — |
| PT-31 | Procédure de contre-appel avant tout changement de coordonnées bancaires | T7 | 4 | Comptabilité | Février 2027 | — |
| PT-32 | Pré-enregistrement auprès de l'ANSSI (espace NIS2) | SMSI-01 A1-3 | — | Pilote, président | Février 2027 | — |

### Priorité P2 — d'ici fin décembre 2027

| ID | Action | Origine | ReCyF | Responsable | Échéance | Budget |
|---|---|---|---|---|---|---|
| PT-03 | Politiques thématiques : contrôle d'accès et **gestion des comptes** (dont mots de passe selon l'ANSSI), **accès physique**, **chiffrement**, **revue des mesures**, classification et marquage | ReCyF 2.B.5, 10.B.5 | 2, 10 | Pilote, RSSI externe | Juin 2027 | — |
| PT-06 | Contrats des prestataires : clauses de sécurité (notification des incidents, MFA, accès à la demande et tracés, droit d'audit), charte de télémaintenance, revue annuelle | T9 ; ReCyF 3.B | 3 | Président, RSSI externe | À chaque renouvellement, au plus tard en décembre 2027 | — |
| PT-09 | Processus d'arrivée, de départ et de changement de fonction (règles, accès, restitution du matériel, désactivation) | ReCyF 4, 10.A.5 | 4, 10 | Pilote, infogéreur | Avril 2027 | — |
| PT-10 | Compléter l'inventaire (NAS, box, switchs, modalités), le tenir dans GLPI ; licences ; élimination sécurisée du matériel | ReCyF 5.A | 5 | Infogéreur, cadre technique | Juin 2027 | — |
| PT-12 | Sécurité physique : local technique fermé, gestion des clés, registre des visiteurs, accompagnement des intervenants ; onduleur, climatisation, détection incendie ; information des salariés sur la vidéosurveillance | ReCyF 6 ; SoA 7.x | 6 | Pilote | Juin 2027 | 1 à 3 k€ |
| PT-13 | Architecture : matrice des flux, **cloisonnement** (modalités, serveurs, postes, administration, vidéo, Wi-Fi), seules les interconnexions nécessaires, revue annuelle des règles | T8 ; ReCyF 7.A, 7.B | 7 | Infogéreur, RSSI externe | Décembre 2027 | 2 à 4 k€ |
| PT-14 | **Pare-feu dédié** (équipement ou VM dédiée, par exemple OPNsense) en remplacement du filtrage du NAS ; VPN retiré du NAS | T8 ; ReCyF 7.B.4 | 7 | Infogéreur | Septembre 2027 | 2 à 5 k€ |
| PT-15 | Protection contre les codes malveillants : vérifier l'antivirus ou l'EDR des postes, l'analyse des pièces jointes ; poste « sas » pour les supports des patients ; règles pour les supports amovibles | ReCyF 9.5 à 9.7, 5.B.2 | 9 | Infogéreur | Juin 2027 | 1 à 3 k€ / an |
| PT-17 | Équipements des constructeurs : relevé des versions, plan de mise à jour avec les constructeurs, **mesures compensatoires** (isolement, télémaintenance à la demande), secrets par défaut | T9 ; ReCyF 5.B.6 à 5.B.9, 10.B.6 | 5, 10 | Cadre technique | Décembre 2027 | — |
| PT-19 | Gestion des droits par profil (NAS, PACS, RIS, Gitea) ; **revue annuelle** des comptes et des droits | ReCyF 10.A.6, 10.C | 10 | Pilote, infogéreur | 1re revue en juin 2027 | — |
| PT-22 | Journalisation : centralisation (VPN, NAS, hyperviseur, Microsoft 365), synchronisation des horloges, conservation hors ligne, alertes de base | ReCyF 12.6 ; SoA 8.15 à 8.17 | 12 | Infogéreur | Décembre 2027 | 2 à 5 k€ |
| PT-24 | Continuité : durées maximales d'interruption et pertes de données admissibles par activité ; plan de reprise de l'hyperviseur (second nœud ou reconstruction rapide) ; mode dégradé pour la téléradiologie | T11 ; ReCyF 13.5 | 13 | Président, RSSI externe | Décembre 2027 | 8 à 15 k€ |
| PT-25 | Gestion de crise : procédure, **liste imprimée** des personnes mobilisables, annuaire des parties prenantes externes | ReCyF 14.1 à 14.4 | 14 | Pilote | Juin 2027 | — |
| PT-28 | RGPD : désigner le DPO, remettre à jour le registre, fixer les durées de conservation, anonymiser les images utilisées hors soin, analyses d'impact | SMSI-04 P1 ; SoA 5.34, 8.10, 8.11, 8.33 | — | Président, pilote | Juin 2027 | Selon l'option choisie pour le DPO |

### Priorité P3 — au cours de 2028

| ID | Action | Origine | ReCyF | Responsable | Échéance | Budget |
|---|---|---|---|---|---|---|
| PT-26 | Exercice sur table « rançongiciel » avec les personnes mobilisables, puis retour d'expérience | T12 ; ReCyF 15.1 | 14, 15 | RSSI externe | Mars 2028, puis chaque année | — |
| PT-27 | Sécurité dans les projets et les acquisitions : exigences de sécurité, recette avant mise en service | SoA 5.8, 8.26, 8.29 | — | Pilote | Mars 2028 | — |
| PT-29 | Audit interne du SMSI et audit technique (test d'intrusion encadré) | SoA 5.35, 8.34 ; ISO § 9.2 | — | RSSI externe (indépendant des travaux audités) ou prestataire | Mars 2028 | 8 à 12 k€ |

## 2. Correspondance avec les mesures de l'analyse de risques

| Mesure EBIOS RM | Actions |
|---|---|
| T1 MFA | PT-16 |
| T2 Sauvegarde déconnectée et testée | PT-23 |
| T3 Comptes d'administration nominatifs | PT-18, PT-20 |
| T4 Bastion, fin des ordinateurs personnels | PT-16 |
| T5 Procédure incidents | PT-21 |
| T6 Règle d'usage de la messagerie | PT-07, PT-08 |
| T7 Contre-appel avant changement de RIB | PT-31 |
| T8 Cloisonnement | PT-13, PT-14 |
| T9 Encadrement des prestataires | PT-06, PT-17 |
| T10 Maintien en condition de sécurité | PT-11 |
| T11 Plan de reprise | PT-24 |
| T12 Exercice de crise | PT-26 |

## 3. Budget indicatif

| | Estimation |
|---|---|
| Actions P1 | ≈ 8,5 à 19 k€ |
| Actions P2 | ≈ 16 à 35 k€ |
| Actions P3 | ≈ 8 à 12 k€ |
| **Total sur 2027-2028** (hors RSSI externe et temps interne) | **≈ 33 à 66 k€** |

Ce budget est cohérent avec l'enveloppe de la note de cadrage (SMSI-02 : 40 à 65 k€ la première année, RSSI externe compris), à condition d'étaler le second nœud d'hyperviseur (PT-24) et l'audit (PT-29).

## 4. Risques résiduels et approbation

Une fois les actions P1 et P2 réalisées, les risques résiduels visés sont ceux de SMSI-08 § 5.4. Le président les **accepte formellement**, et approuve le plan et la déclaration d'applicabilité (ISO 27001 § 6.1.3 f).

| Rôle | Nom | Date | Décision |
|---|---|---|---|
| Président (approbation du plan, de la SoA et des risques résiduels) | | | ☐ Approuvé ☐ À revoir |
