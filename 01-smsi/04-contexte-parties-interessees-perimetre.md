# Contexte, parties intéressées et périmètre du SMSI — CIM3V

| | |
|---|---|
| Référence | SMSI-04 |
| Version | 0.1 — 2026-12-03 |
| Statut | Brouillon, **à valider en comité sécurité** |
| Rédaction | Pilote SMSI, avec assistance IA ; relecture RSSI externe |
| Classification | **Confidentiel** (mentionne des faiblesses du SI) |
| Réexamen | Annuel (revue de direction) et à tout changement significatif |
| Exigences couvertes | ISO 27001:2022 § 4.1, 4.2, 4.3 ; ReCyF obj. 1 (en partie) et 2 |

---

## 1. Enjeux externes (§ 4.1)

| Domaine | Enjeu | Effet sur la sécurité |
|---|---|---|
| Réglementaire | NIS2 / loi Résilience (entité importante), ReCyF | Obligations de moyens, d'enregistrement, de notification ; responsabilité du président |
| Réglementaire | RGPD : données de santé à grande échelle | Registre, analyses d'impact, gestion des violations (72 h à la CNIL) ; DPO probablement obligatoire (**à préciser** : un DPO est-il désigné ?) |
| Réglementaire | Code de la santé publique : signalement des incidents (L.1111-8-2), conservation du dossier médical, HDS pour l'hébergement externalisé | Double circuit de signalement ; choix des hébergeurs |
| Réglementaire | Dispositifs médicaux (marquage CE) | Les modalités ne peuvent pas être modifiées sans l'accord du constructeur |
| Menace | Rançongiciels ciblant la santé, hameçonnage, fraude au faux fournisseur ou au faux RIB, attaques par les prestataires | Disponibilité et confidentialité prioritaires |
| Marché | Clients soumis à NIS2 (clinique, CH), concentration du secteur de l'imagerie | Exigences contractuelles de sécurité ; la sécurité devient un argument commercial |
| Technologie | Dépendance aux constructeurs et aux éditeurs (RIS, MSSanté), développement de la téléradiologie | Accès distants à sécuriser ; maîtrise de la chaîne d'approvisionnement |
| Assurance | Questionnaires de cybersécurité des assureurs (MFA, sauvegardes hors ligne) | Conditions de couverture ou de prime |

## 2. Enjeux internes (§ 4.1)

| Domaine | Enjeu | Effet sur la sécurité |
|---|---|---|
| Gouvernance | SELAS avec 6 associés médecins ; décisions collégiales | Engagement à construire ; instance dédiée nécessaire (comité sécurité) |
| Ressources | Aucun informaticien interne ; infogéreur de 5 personnes | Dépendance forte ; séparation entre l'exécution (infogéreur) et le contrôle (RSSI externe) |
| Culture | Priorité au soin et à la fluidité ; sécurité perçue comme une contrainte | Mesures simples, sensibilisation adaptée aux métiers |
| Technique | NAS concentrant l'annuaire, le VPN, le pare-feu, les fichiers et les sauvegardes ; hyperviseur à nœud unique ; segmentation sommaire | Points uniques de défaillance ; propagation facilitée d'une attaque |
| Technique | Modalités sous des systèmes d'exploitation anciens, télémaintenance des constructeurs | Vulnérabilités durables ; cloisonnement indispensable |
| Activité | Téléradiologie de nuit (engagement envers la clinique), dépistage organisé | Exigences de continuité 24 h/24 |
| Finances | Investissements lourds (IRM, scanner) ; budget informatique limité | Priorisation par les risques |

## 3. Parties intéressées et leurs attentes (§ 4.2)

| Partie intéressée | Attentes en matière de sécurité | Exigence légale ou contractuelle ? | Prise en compte par le SMSI |
|---|---|---|---|
| **Patients** | Confidentialité des données de santé, accès à leurs images et comptes rendus, continuité des examens | Légale (RGPD, CSP) | Oui |
| **ANSSI** | Enregistrement, objectifs ReCyF 1 à 15, notification des incidents (24 h / 72 h / 1 mois) | Légale (NIS2) | Oui |
| **ARS / CERT Santé** | Signalement des incidents graves | Légale (CSP L.1111-8-2) | Oui |
| **CNIL** | Conformité RGPD, notification des violations sous 72 h | Légale | Oui (articulation avec le DPO) |
| **Clinique Saint-Aubin** | Disponibilité de la téléradiologie de nuit, sécurité de l'accès à son SI, notification des incidents | Contractuelle (actuelle ou à venir) | Oui |
| **Centre hospitalier** | Continuité du partage d'IRM, échanges d'images sécurisés | Contractuelle (convention) | Oui |
| **Centre régional de coordination des dépistages** | Transmission fiable et confidentielle des résultats | Réglementaire (cahier des charges du dépistage) | Oui |
| **Assurance maladie** | Facturation SESAM-Vitale sécurisée (cartes CPS/CPE) | Légale et conventionnelle | Oui |
| **Médecins prescripteurs** | Réception des comptes rendus par messagerie sécurisée de santé | Réglementaire (MSSanté) | Oui |
| **Associés** | Pérennité de l'activité, maîtrise des coûts, protection de leur responsabilité | Statuts | Oui (revue de direction) |
| **Salariés** | Outils disponibles, règles claires, absence de surveillance excessive (vidéo, journaux) | Légale (droit du travail, CNIL) | Oui (charte, information du CSE si applicable) |
| **Infogéreur, éditeur RIS, constructeurs** | Accès pour assurer leur maintenance | Contractuelle | Oui (encadrement des accès) |
| **Hébergeur HDS** | Respect des conditions du contrat | Contractuelle | Oui |
| **Assureur** | Mesures minimales (MFA, sauvegardes hors ligne) | Contractuelle | Oui |

## 4. Périmètre du SMSI (§ 4.3)

### 4.1 Énoncé du périmètre
> *« Le système de management de la sécurité de l'information de CIM3V couvre l'ensemble des activités d'imagerie médicale diagnostique (IRM, scanner, radiologie conventionnelle, mammographie, échographie), d'interprétation sur site et à distance, de téléradiologie pour les établissements partenaires, ainsi que les activités support (accueil, prise de rendez-vous, facturation, gestion administrative), sur les sites de Vallée-Haute et de Vallée-Basse et sur les postes de télé-interprétation des radiologues. »*

### 4.2 Ce qui est inclus

| Catégorie | Éléments |
|---|---|
| Sites | Vallée-Haute (site principal, local technique), Vallée-Basse (antenne) |
| Lieux distants | Domiciles des radiologues, **pour les seuls postes de télé-interprétation** fournis ou validés par CIM3V |
| Personnes | Associés, salariés, intérimaires ; prestataires **lorsqu'ils interviennent sur le SI** |
| Applications | PACS (Orthanc), visualiseur (OHIF), RIS, facturation SESAM-Vitale, MSSanté, liaison avec le DMP, messagerie et bureautique Microsoft 365 |
| Infrastructure | Hyperviseur Proxmox et ses VM, NAS Synology (annuaire, VPN, pare-feu, fichiers, sauvegardes), box d'accès Internet, switchs, Wi-Fi, liaison inter-sites, vidéosurveillance, postes, consoles de diagnostic, imprimantes |
| Équipements biomédicaux | Modalités (IRM, scanner, radiologie, mammographe, échographes), pour leur **connexion au SI et leurs accès de télémaintenance** |
| Services externalisés | Portail patient et sauvegarde hors site (hébergeur HDS), messagerie en ligne : inclus au titre de la **maîtrise des fournisseurs** (le SMSI couvre le contrat, le contrôle et les interfaces, pas l'exploitation interne du prestataire) |
| Données | Données de santé, données administratives des patients et des salariés, images de vidéosurveillance |

### 4.3 Interfaces et dépendances (hors périmètre, mais encadrées)

| Interface | Nature | Traitement |
|---|---|---|
| SI de la clinique Saint-Aubin | Les radiologues accèdent au PACS de la clinique pour la téléradiologie | Hors périmètre : SI de la clinique. Les **postes et comptes CIM3V** qui y accèdent sont dans le périmètre ; convention de sécurité à établir |
| SI du centre hospitalier | Échanges d'images DICOM | Flux couverts ; SI du CH hors périmètre |
| Systèmes internes des constructeurs | Télémaintenance | Hors périmètre ; points d'accès encadrés contractuellement et techniquement |
| Hébergeur HDS, éditeur du RIS | Services externalisés | Exploitation hors périmètre ; contrat et contrôle dans le périmètre |
| Téléservices nationaux (Assurance maladie, DMP, MSSanté) | Services de l'État et de l'Assurance maladie | Hors périmètre ; respect de leurs conditions d'usage |

### 4.4 Exclusions
**Aucune activité ni aucun site n'est exclu.** Ce choix est volontaire. ReCyF s'applique à l'ensemble des SI de l'entité : un SI laissé hors du SMSI devrait quand même atteindre les objectifs, sans le cadre de pilotage et de preuve que fournit le SMSI. Une exclusion créerait donc un écart NIS2.

Les ordinateurs personnels des radiologues ne servent pas à la télé-interprétation. Ils sont donc **hors périmètre**, et la politique d'accès distant devra **interdire** leur usage pour accéder au SI (à confirmer : c'est une décision à prendre en comité).

## 5. Points à préciser

| # | Point | Réponse (2026-12-03) | Suite à donner |
|---|---|---|---|
| P1 | Un DPO est-il désigné ? | **Non formellement.** La pilote SMSI joue ce rôle de fait ; registre CNIL rempli une fois, jamais mis à jour | **Écart RGPD (art. 37)**. Décision du comité : désigner la pilote auprès de la CNIL, après une analyse de conflit d'intérêts, ou recourir à un DPO externe mutualisé. Remettre le registre à jour |
| P2 | Postes de télé-interprétation ? | **Mixte** : consoles CIM3V, mais aussi des ordinateurs personnels pour les avis rapides | Usage des ordinateurs personnels à **interdire** dans la politique d'accès distant (ReCyF obj. 8), ou à encadrer par une solution sans données locales (bastion web). Décision du comité |
| P3 | Convention de sécurité avec la clinique ? | **Non** : contrat commercial seul ; accès par le VPN de la clinique avec des comptes créés par sa DSI | Proposer à la clinique une convention de sécurité (accès, MFA, révocation des comptes à chaque départ, notification réciproque des incidents) |
| P4 | CSE ? | **Non** : procès-verbal de carence | Pas de consultation possible, mais **information individuelle préalable des salariés** obligatoire pour tout dispositif de contrôle (vidéosurveillance, journalisation) : code du travail L.1222-4, recommandations de la CNIL |

## 6. Validation

| Instance | Date | Décision |
|---|---|---|
| Comité sécurité | | ☐ Validé ☐ À revoir |
