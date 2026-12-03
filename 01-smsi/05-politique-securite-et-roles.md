# Politique de sécurité des systèmes d'information (PSSI) et organisation de la sécurité — CIM3V

| | |
|---|---|
| Référence | SMSI-05 |
| Version | 0.1 — 2026-12-03 |
| Statut | Brouillon, **à approuver par le président en comité sécurité** |
| Rédaction | Pilote SMSI, avec assistance IA ; relecture RSSI externe |
| Classification | Interne (partie A diffusable à tout le personnel et aux prestataires) |
| Réexamen | **Au moins une fois par an**, et en cas d'évolution majeure de la menace ou du contexte |
| Exigences couvertes | ISO 27001:2022 § 5.1, 5.2, 5.3, 6.2 et mesures 5.1 à 5.4 ; ReCyF obj. 2 (2.A et 2.B) |

---

# Partie A — Politique de sécurité

## A.1 Engagement de la direction
Le président de CIM3V est **responsable de la sécurité numérique** de l'entreprise et de sa conformité aux exigences légales et réglementaires, en particulier celles de la transposition française de NIS2. Il approuve la présente politique, alloue les ressources nécessaires, approuve les mesures de sécurité, accepte les risques résiduels et supervise la démarche (voir la lettre d'engagement SMSI-03).

## A.2 Orientations stratégiques
La sécurité numérique sert la mission de CIM3V : **réaliser et interpréter des examens d'imagerie fiables, pour chaque patient, dans les délais**. Par ordre de priorité, elle vise à garantir :
1. **La disponibilité** des moyens de diagnostic : modalités, PACS, RIS, téléradiologie ;
2. **La confidentialité** des données de santé des patients ;
3. **L'intégrité** des images, des comptes rendus et des données de facturation ;
4. **La traçabilité** des accès aux données de santé et des actions d'administration.

## A.3 Objectifs de sécurité (§ 6.2)
*Objectifs initiaux, à ajuster après l'analyse de risques.*

| # | Objectif | Indicateur | Cible |
|---|---|---|---|
| OS1 | Pouvoir reprendre l'activité d'imagerie après la perte du serveur principal | Délai de reprise PACS/RIS mesuré lors d'un test | ≤ 8 h ouvrées (hypothèse) |
| OS2 | Disposer de sauvegardes restaurables et à l'abri d'un rançongiciel | Test de restauration réussi | 1 par trimestre |
| OS3 | Protéger tous les accès distants par authentification multifacteur | % des accès distants avec MFA | 100 % |
| OS4 | Supprimer les comptes d'administration partagés | Nombre de comptes d'administration partagés | 0 |
| OS5 | Sensibiliser l'ensemble du personnel | % du personnel sensibilisé dans l'année | ≥ 90 % |
| OS6 | Notifier les incidents dans les délais | Notifications ANSSI dans les délais / incidents importants | 100 % |
| OS7 | Encadrer les prestataires ayant accès au SI | % de contrats avec clauses de sécurité | 100 % à la prochaine échéance |

## A.4 Principes de sécurité
1. **Approche par les risques** : les mesures sont choisies selon une analyse de risques (EBIOS RM simplifiée) et réexaminées chaque année.
2. **Moindre privilège et besoin d'en connaître** : chacun n'accède qu'à ce dont il a besoin pour son travail.
3. **Comptes nominatifs** : aucun compte partagé, sauf exception justifiée et tracée ; comptes d'administration distincts des comptes de travail.
4. **Défense en profondeur et cloisonnement** : les modalités, les serveurs, les postes, l'administration, la vidéosurveillance et le Wi-Fi invités sont séparés.
5. **Sécurité des fournisseurs** : tout prestataire qui accède au SI est soumis à des exigences contractuelles et à des accès encadrés.
6. **Signalement sans blâme** : tout incident ou erreur doit être signalé immédiatement ; un signalement de bonne foi n'est jamais sanctionné.
7. **Conformité** : NIS2, RGPD, code de la santé publique, HDS, exigences sectorielles (dépistage organisé, téléservices de santé). Les spécificités des dispositifs médicaux sont prises en compte.
8. **Amélioration continue** : indicateurs, audit interne et revue de direction annuels.

## A.5 Politiques thématiques
La PSSI est déclinée en politiques thématiques. Celles marquées ★ sont **exigées au minimum par ReCyF** (objectif 2).

| Politique thématique | Échéance prévue |
|---|---|
| ★ Contrôle d'accès logique et **gestion des comptes** | J3 |
| ★ Contrôle d'accès **physique** | J3 |
| ★ Usage du **chiffrement** | J3 |
| ★ **Revue de l'application** des mesures de sécurité | J3 |
| Accès distants et téléradiologie | J3 |
| Sauvegarde et continuité | J3 |
| Gestion des incidents (double circuit ANSSI et autorités sanitaires) | J4 |
| Sécurité des relations avec les fournisseurs | J3 |
| Charte d'utilisation du SI et usage de l'IA | J3 |
| Gestion des équipements biomédicaux connectés | J5 |

## A.6 Sanctions
Le non-respect de la présente politique peut entraîner des mesures disciplinaires pour les salariés, et des mesures contractuelles pour les prestataires, conformément au règlement intérieur et aux contrats.

---

# Partie B — Organisation de la sécurité (§ 5.3)

## B.1 Rôles et responsabilités

| Rôle | Titulaire | Responsabilités |
|---|---|---|
| **Président** (dirigeant exécutif) | Dr [Président] | Responsable de la sécurité numérique et de la conformité NIS2 ; préside le comité sécurité ; approuve la PSSI, les mesures et l'acceptation des risques résiduels ; décide des notifications aux autorités |
| **Pilote SMSI** (référente sécurité) | Responsable administrative et qualité | Anime le SMSI au quotidien : documentation, plan d'action, indicateurs, sensibilisation, veille réglementaire ; point de contact interne pour les incidents ; prépare le comité |
| **RSSI externe** | Prestataire à temps partagé | Conseille le président ; méthode (analyse de risques, conformité ReCyF, SoA) ; contrôle les mesures techniques mises en place par l'infogéreur ; appui en cas d'incident ; **point de contact technique de l'ANSSI** (hypothèse) |
| **Référent métier** | Un radiologue associé | Porte la voix des radiologues ; évalue l'impact métier des mesures et des incidents ; relais auprès des associés |
| **Infogéreur** | Prestataire local | **Met en œuvre** les mesures techniques ; administre les systèmes avec des comptes nominatifs ; signale tout incident sans délai ; ne contrôle pas ses propres actions |
| **Cadre technique / physique médicale** | Salarié | Interface avec les constructeurs ; inventaire et cloisonnement des modalités ; encadrement des télémaintenances |
| **DPO** | *De fait : la pilote SMSI, sans désignation formelle (écart P1 de SMSI-04)* | Conformité RGPD, registre, analyses d'impact ; articulation des notifications CNIL avec les notifications NIS2. **Le cumul avec le rôle de pilote SMSI** doit faire l'objet d'une analyse de conflit d'intérêts : la pilote ne doit pas décider seule des finalités ni des moyens des traitements |
| **Utilisateurs** | Tout le personnel | Respectent la charte ; signalent les incidents ; suivent la sensibilisation |

## B.2 Matrice RACI des principales activités
R = réalise, A = approuve (responsable final), C = consulté, I = informé.

| Activité | Président | Pilote | RSSI ext. | Réf. métier | Infogéreur |
|---|---|---|---|---|---|
| Politique de sécurité | A | R | C | C | I |
| Analyse de risques | A | R | R | C | C |
| Acceptation des risques résiduels | A | C | C | C | I |
| Analyse de conformité ReCyF / SoA | A | R | R | I | C |
| Mise en œuvre des mesures techniques | I | C | C | I | R |
| Contrôle des mesures techniques | I | C | R/A | I | C |
| Gestion d'un incident | A | R | R | C | R |
| Notification ANSSI et autorités sanitaires | A | R | C | I | I |
| Sensibilisation | I | R | C | C | I |
| Audit interne | I | C | R (si indépendant du périmètre audité) | I | C |
| Revue de direction | A/R | R | C | C | I |

## B.3 Séparation des tâches
L'infogéreur **exécute**, le RSSI externe **contrôle**, le président **décide**. Aucun prestataire ne valide ses propres travaux. L'audit interne est confié à une personne qui n'a pas mis en œuvre les mesures auditées.

## B.4 Comité sécurité (instance créée par la présente politique)

| Élément | Contenu |
|---|---|
| Composition | Président (préside), pilote SMSI (secrétariat), RSSI externe, référent métier ; infogéreur et cadre technique **sur invitation** |
| Fréquence | **Trimestrielle** ; réunion extraordinaire en cas d'incident majeur |
| Missions | Suivre les risques, les indicateurs et le plan d'action ; décider des mesures et des budgets ; accepter les risques résiduels ; examiner les incidents ; valider les documents du SMSI |
| Ordre du jour type | 1. Suivi des décisions précédentes. 2. Indicateurs. 3. Incidents du trimestre. 4. Avancement du plan d'action. 5. Évolutions (menace, réglementation, SI). 6. Décisions à prendre |
| Traces | Compte rendu rédigé par la pilote, approuvé par le président, archivé dans le SMSI (preuve de la supervision par la direction, art. 20 NIS2) |
| Revue de direction | Une fois par an, devant les associés, avec les éléments d'entrée du § 9.3 de l'ISO 27001 |

## B.5 Contacts avec les autorités et les groupes spécialisés (mesures 5.5 et 5.6)
- **ANSSI / CERT-FR** : enregistrement, notification des incidents.
- **ARS et CERT Santé** : signalement des incidents graves (CSP L.1111-8-2).
- **CNIL** : notification des violations de données personnelles.
- **Gendarmerie / police** : dépôt de plainte en cas d'attaque.
- **Cybermalveillance.gouv.fr**, **CSIRT régional**, **GRADeS** (groupement régional d'appui au développement de la e-santé) : assistance et veille.

---

## Approbation

| Rôle | Nom | Date | Signature |
|---|---|---|---|
| Président | | | |
