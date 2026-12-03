# Note de cadrage — Projet « SMSI & conformité NIS2 » — CIM3V

| | |
|---|---|
| Référence | SMSI-02 |
| Version | 0.2 — 2026-12-03 |
| Statut | Brouillon, **à présenter au président puis à la réunion des associés** |
| Rédaction | Pilote SMSI (responsable administrative et qualité), avec assistance IA |
| Classification | Interne |
| Réexamen | À chaque jalon du projet |

---

## 1. Pourquoi ce projet ?

1. **Obligation légale.** CIM3V est une **entité importante** au sens de NIS2 (voir SMSI-01). Une fois la loi Résilience promulguée, elle devra s'enregistrer auprès de l'ANSSI, atteindre les objectifs 1 à 15 du référentiel ReCyF et notifier ses incidents importants. Le président en porte la responsabilité.
2. **Exigences des clients.** La clinique Saint-Aubin et le centre hospitalier sont eux-mêmes soumis à NIS2. Ils exigeront des garanties sur la téléradiologie et la continuité de service.
3. **Risque réel.** Le secteur de la santé est une cible privilégiée des rançongiciels. Avec le SI actuel (NAS concentrant les fonctions critiques, sauvegardes jamais testées, accès distants sans authentification multifacteur), une attaque pourrait **arrêter l'activité pendant plusieurs semaines** et exposer les données de dizaines de milliers de patients.
4. **Obligations existantes non tenues** : RGPD (données de santé), signalement des incidents aux autorités sanitaires (art. L.1111-8-2 du CSP), hébergement certifié HDS pour les données externalisées.

## 2. Objectifs

| # | Objectif | Indicateur de réussite |
|---|---|---|
| O1 | Mettre en place une gouvernance de la sécurité placée sous la responsabilité du président | Comité sécurité installé et réuni chaque trimestre ; politique de sécurité signée |
| O2 | Construire un SMSI conforme à l'ISO 27001:2022 sur **toute l'entreprise** | Tous les documents obligatoires de l'ISO 27001 produits ; un cycle complet (audit interne et revue de direction) réalisé |
| O3 | Atteindre les objectifs ReCyF 1 à 15 | Analyse de conformité à jour ; écarts corrigés ou couverts par un plan d'action daté |
| O4 | Être prêt à notifier un incident en 24 h | Procédure testée lors d'un exercice |

> **La certification ISO 27001 n'est pas un objectif du projet.** Le but est un SMSI *conforme* à la norme, qui sert de méthode et de preuve pour NIS2. Comme ce SMSI respectera la norme, une certification resterait possible plus tard si un client l'exigeait ou si elle devenait un argument commercial.

## 3. Périmètre
**Toute l'entreprise** : les deux sites (Vallée-Haute et Vallée-Basse), toutes les activités (imagerie, interprétation, téléradiologie, accueil, facturation, gestion), l'ensemble des SI, y compris les postes de télé-interprétation des radiologues. Le détail figure dans SMSI-04.

## 4. Organisation du projet

| Rôle | Titulaire | Temps estimé |
|---|---|---|
| Sponsor, responsable NIS2 | Président | 2 h par mois et les comités |
| Pilote SMSI (référente sécurité interne) | Responsable administrative et qualité | ≈ 20 % (1 jour par semaine) |
| RSSI externe à temps partagé | Prestataire à sélectionner | 1,5 jour par mois (hypothèse) |
| Référent métier | Un radiologue associé | 2 h par mois |
| Contributeur technique | Infogéreur | Selon les chantiers (contrat à revoir) |
| Instance de décision | **Comité sécurité trimestriel (à créer)** | 1 h 30 par trimestre |

## 5. Démarche et jalons (hypothèse : lancement en janvier 2027)

| Jalon | Contenu | Échéance |
|---|---|---|
| J0 | Décision de lancement, lettre d'engagement signée, 1er comité sécurité | Janvier 2027 |
| J1 | Socle de gouvernance : contexte, périmètre, politique, rôles. Pré-enregistrement ANSSI | Février 2027 |
| J2 | Inventaire des SI et des actifs (ReCyF obj. 1), analyse de risques EBIOS RM simplifiée | Avril 2027 |
| J3 | Analyse de conformité ReCyF, déclaration d'applicabilité, plan de traitement validé | Juin 2027 |
| J4 | **Mesures urgentes** : authentification multifacteur sur les accès distants, sauvegarde déconnectée testée, comptes d'administration nominatifs, procédure incidents | Septembre 2027 |
| J5 | Mise en œuvre du plan de traitement (architecture, prestataires, continuité, sensibilisation) | Fil de l'eau 2027-2028 |
| J6 | Exercice de crise, audit interne, revue de direction (premier cycle complet) | Mars 2028 |

> Certaines mesures urgentes (J4) peuvent être avancées sans attendre l'analyse de risques. Le comité sécurité pourra les décider dès J0.

## 6. Budget prévisionnel (hypothèses à affiner)

| Poste | Année 1 | Années suivantes |
|---|---|---|
| RSSI externe (1,5 j/mois) | 15 à 20 k€ | 15 à 20 k€ |
| Temps interne de la pilote (≈ 20 %) | Coût interne | Coût interne |
| Mesures techniques prioritaires (MFA, sauvegarde déconnectée, segmentation, second hyperviseur ou PRA) | 15 à 30 k€ | Maintenance |
| Sensibilisation et formation (dont formation de la direction, exigée par l'art. 20 de NIS2) | 3 à 5 k€ | 2 à 3 k€ |
| Tests d'intrusion ou audit technique | 8 à 12 k€ | Selon besoin |
| **Total indicatif** | **≈ 40 à 65 k€** | **≈ 20 à 35 k€** |

Pour comparaison, une attaque par rançongiciel coûte couramment plusieurs centaines de milliers d'euros (arrêt d'activité, reconstruction, gestion de crise), sans compter les sanctions NIS2 et RGPD possibles.

## 7. Risques du projet

| Risque                                                                        | Parade                                                                         |
| ----------------------------------------------------------------------------- | ------------------------------------------------------------------------------ |
| Disponibilité insuffisante de la pilote (activité administrative prioritaire) | Temps dédié acté par la direction ; délégation d'une partie de ses tâches      |
| Désengagement des associés (« ce n'est pas médical »)                         | Revue de direction annuelle devant les associés ; référent métier radiologue   |
| Dépendance à l'infogéreur, qui serait juge et partie                          | Rôles distincts : l'infogéreur exécute, le RSSI externe contrôle               |
| Textes définitifs différents du projet de loi                                 | Veille réglementaire ; revue de l'analyse d'assujettissement à la publication  |
| Constructeurs des modalités réticents (mises à jour, accès)                   | Traitement dans le volet fournisseurs ; mesures compensatoires (cloisonnement) |

## 8. Décisions demandées à la direction
1. Lancer le projet sur le périmètre « toute l'entreprise ».
2. Désigner la pilote SMSI et lui accorder environ 20 % de son temps.
3. Autoriser la consultation de prestataires pour le RSSI externe à temps partagé.
4. Créer le comité sécurité trimestriel.
5. Approuver l'enveloppe budgétaire de l'année 1.

## 9. Validation

| Rôle                 | Nom | Date | Décision            |
| -------------------- | --- | ---- | ------------------- |
| Président            |     |      | ☐ Validé ☐ À revoir |
| Réunion des associés |     |      | ☐ Validé ☐ À revoir |
