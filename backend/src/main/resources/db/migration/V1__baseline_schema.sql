-- Baseline migration: captures the schema as it already exists in the
-- production database (which has been running under Hibernate's
-- ddl-auto: update up to now, with no Flyway history table of its own).
--
-- On production this migration is never actually executed — see
-- spring.flyway.baseline-on-migrate in application.yml — it exists so a
-- genuinely fresh database (local dev, CI, a new environment) ends up with
-- the exact same schema. It intentionally seeds only non-personal,
-- universal reference data (Moroccan regions/provinces, the fixed catalog
-- of programme types) and NOT any beneficiary/personnel/user data, which
-- never belongs in version control.

-- --------------------------------------------------------
-- accompagnement
-- --------------------------------------------------------

CREATE TABLE `accompagnement` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `adresse_accompagnement` varchar(255) DEFAULT NULL,
  `email_accompagnement` varchar(255) DEFAULT NULL,
  `nom_accompagnement` varchar(255) DEFAULT NULL,
  `preciser_accompagnement` varchar(255) DEFAULT NULL,
  `prenom_accompagnement` varchar(255) DEFAULT NULL,
  `telephone_accompagnement` varchar(255) DEFAULT NULL,
  `beneficiaire_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- beneficiaire
-- --------------------------------------------------------

CREATE TABLE `beneficiaire` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `adresse_parent` varchar(255) DEFAULT NULL,
  `alias` varchar(255) DEFAULT NULL,
  `cin` varchar(255) DEFAULT NULL,
  `couverture_sociale` varchar(255) DEFAULT NULL,
  `date_entree` date DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  `date_sortie` date DEFAULT NULL,
  `description` text,
  `description_physique` text,
  `etat_comportement` varchar(255) DEFAULT NULL,
  `etat_sante_psychique` varchar(255) DEFAULT NULL,
  `lieu_naissance` varchar(255) DEFAULT NULL,
  `motif_sortie` varchar(255) DEFAULT NULL,
  `nationalite` varchar(255) DEFAULT NULL,
  `nom` varchar(255) NOT NULL,
  `nom_ar` varchar(255) DEFAULT NULL,
  `nom_mere` varchar(255) DEFAULT NULL,
  `nom_pere` varchar(255) DEFAULT NULL,
  `nom_tuteur` varchar(255) DEFAULT NULL,
  `num_acte_naissance` varchar(255) DEFAULT NULL,
  `num_passeport` varchar(255) DEFAULT NULL,
  `numero_dossier` varchar(255) DEFAULT NULL,
  `photo_url` varchar(255) DEFAULT NULL,
  `prenom` varchar(255) NOT NULL,
  `prenom_ar` varchar(255) DEFAULT NULL,
  `revenu_mensuel` varchar(255) DEFAULT NULL,
  `sexe` enum('MASCULIN','FEMININ') DEFAULT NULL,
  `situation_difficulte` enum('ENFANT_EN_SITUATION_DE_RUE','ENFANT_EN_SITUATION_DE_HANDICAP','ENFANT_EN_CONFLIT_AVEC_LA_LOI','ENFANT_VICTIME_DE_VIOLENCE','ENFANT_ABANDONNE','ENFANT_EN_SITUATION_DE_TRAVAIL','FEMME_EN_SITUATION_DE_VIOLENCE','PERSONNE_AGEE','AUTRE') DEFAULT NULL,
  `situation_familiale` varchar(255) DEFAULT NULL,
  `situation_professionnelle` varchar(255) DEFAULT NULL,
  `situation_scolaire` varchar(255) DEFAULT NULL,
  `source_revenu` varchar(255) DEFAULT NULL,
  `telephone` varchar(255) DEFAULT NULL,
  `telephone_parent` varchar(255) DEFAULT NULL,
  `temoignage_famille` varchar(255) DEFAULT NULL,
  `type_piece_identite` varchar(255) DEFAULT NULL,
  `visitesadomicile` bit(1) DEFAULT NULL,
  `assistante_sociale_id` binary(16) DEFAULT NULL,
  `etablissement_centre_id` bigint DEFAULT NULL,
  `prestation_id` bigint DEFAULT NULL,
  `programme_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- besoin_exprime
-- --------------------------------------------------------

CREATE TABLE `besoin_exprime` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `description` text,
  `libelle` varchar(255) DEFAULT NULL,
  `beneficiaire_id` bigint NOT NULL,
  `prestation_id` bigint DEFAULT NULL,
  `programme_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- dossier_scolaire
-- --------------------------------------------------------

CREATE TABLE `dossier_scolaire` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `decisions` text,
  `piece_jointe_url` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `beneficiaire_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- etablissement_centre
-- --------------------------------------------------------

CREATE TABLE `etablissement_centre` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `autorise` bit(1) DEFAULT NULL,
  `capacite_accueil` int DEFAULT NULL,
  `certificat_propriete_url` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `composant` varchar(255) DEFAULT NULL,
  `date_achat` date DEFAULT NULL,
  `date_construction` date DEFAULT NULL,
  `date_exploitation` date DEFAULT NULL,
  `etages_utilises` varchar(255) DEFAULT NULL,
  `etat_construction` varchar(255) DEFAULT NULL,
  `fax` varchar(255) DEFAULT NULL,
  `gerer_par` enum('EN','ASSOCIATION','AUTRE') DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `litige` bit(1) DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `loyer` bit(1) DEFAULT NULL,
  `mappe_cadastrale_url` varchar(255) DEFAULT NULL,
  `milieu` enum('URBAIN','RURAL') DEFAULT NULL,
  `montant_loyer` double DEFAULT NULL,
  `nom_ar` varchar(255) NOT NULL,
  `nom_fr` varchar(255) NOT NULL,
  `nombre_etage` int DEFAULT NULL,
  `numero_autorisation` varchar(255) DEFAULT NULL,
  `numerotitre` varchar(255) DEFAULT NULL,
  `observation` text,
  `paie_loyer` varchar(255) DEFAULT NULL,
  `personne_responsable_centre` varchar(255) DEFAULT NULL,
  `photo_url` varchar(255) DEFAULT NULL,
  `plan_architecture` bit(1) DEFAULT NULL,
  `plan_architecture_url` varchar(255) DEFAULT NULL,
  `plan_situation` bit(1) DEFAULT NULL,
  `plan_situation_url` varchar(255) DEFAULT NULL,
  `prix_batiment` double DEFAULT NULL,
  `proprietecentre` enum('ENTRAIDE','COMMUNE','DOMAINE','ASSOCIATION','AUTRE') DEFAULT NULL,
  `raccordement_eau_potable` bit(1) DEFAULT NULL,
  `raccordement_electricite` bit(1) DEFAULT NULL,
  `raisons_conflit` varchar(255) DEFAULT NULL,
  `superficie_terrain` double DEFAULT NULL,
  `superficie_totale_etages` double DEFAULT NULL,
  `surface_batie` double DEFAULT NULL,
  `telephone` varchar(255) DEFAULT NULL,
  `type_local` enum('CENTRE_SOCIALE','DELEGATION','COORDINATION','DEPOT','AUTRE') DEFAULT NULL,
  `utilisation` varchar(255) DEFAULT NULL,
  `province_id` bigint DEFAULT NULL,
  `region_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- etablissement_partenaire
-- --------------------------------------------------------

CREATE TABLE `etablissement_partenaire` (
  `etablissement_id` bigint NOT NULL,
  `partenaire_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- etablissement_prestation
-- --------------------------------------------------------

CREATE TABLE `etablissement_prestation` (
  `etablissement_id` bigint NOT NULL,
  `prestation_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- etablissement_programme
-- --------------------------------------------------------

CREATE TABLE `etablissement_programme` (
  `etablissement_id` bigint NOT NULL,
  `programme_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- formation_continue
-- --------------------------------------------------------

CREATE TABLE `formation_continue` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `attestation_url` varchar(255) DEFAULT NULL,
  `date_debut` date DEFAULT NULL,
  `date_fin` date DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `duree_jours` int DEFAULT NULL,
  `lieu` varchar(255) DEFAULT NULL,
  `organisme` varchar(255) DEFAULT NULL,
  `titre` varchar(255) NOT NULL,
  `etablissement_centre_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- formation_personnel
-- --------------------------------------------------------

CREATE TABLE `formation_personnel` (
  `formation_id` bigint NOT NULL,
  `personnel_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- organigramme
-- --------------------------------------------------------

CREATE TABLE `organigramme` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `fichier_url` varchar(255) DEFAULT NULL,
  `titre` varchar(255) NOT NULL,
  `etablissement_centre_id` bigint DEFAULT NULL,
  `responsable_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- partenaire
-- --------------------------------------------------------

CREATE TABLE `partenaire` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `nom_ar` varchar(255) NOT NULL,
  `nom_fr` varchar(255) NOT NULL,
  `responsable` varchar(255) DEFAULT NULL,
  `telephone` varchar(255) DEFAULT NULL,
  `type` enum('ONG','ASSOCIATION','INSTITUTION_PUBLIQUE','ENTREPRISE_PRIVEE','ORGANISME_INTERNATIONAL','AUTRE') DEFAULT NULL,
  `province_id` bigint DEFAULT NULL,
  `region_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- personnel
-- --------------------------------------------------------

CREATE TABLE `personnel` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `activite` int DEFAULT NULL,
  `adaptation_professionnelle` int DEFAULT NULL,
  `assiduite_pointage` int DEFAULT NULL,
  `autonomie` int DEFAULT NULL,
  `categorie` varchar(255) DEFAULT NULL,
  `cin` varchar(255) DEFAULT NULL,
  `communication` int DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  `date_recrutement` date DEFAULT NULL,
  `diplome` enum('BTS','DUT','BEP','DEUG','DEUST','DEUP','LICENCE','MASTER','CSP','DQP','DSP','DT','DTS','CQP','DOCTORAT') DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `fonction` enum('DIRECTEUR','INSPECTEUR','SOUS_DIRECTEUR','CHEF_DE_DIVISION','CHEF_DE_SERVICE','DIRECTEUR_REGIONAL','DIRECTEUR_PROVINCIAL','DIRECTEUR_DU_CENTRE','RESPONSABLE_ADMINISTRATIF_FINANCIER','AGENT_SURVEILLANCE_SECURITE','ASSISTANT_SOCIAL','MEDECIN','INFIRMIER','PSYCHOLOGUE','EDUCATEUR','FORMATEUR','CHEF_BUREAU_ADMINISTRATIF_TECHNIQUE') DEFAULT NULL,
  `grade` enum('AGENT_CET_ENTRAIDE_NLE','REDACTEUR','SECRETAIRE_PRINCIPAL','AGENT_EXECUTION_PRINCIPAL','AGENT_EXECUTION','AGENT_DE_SERVICE','ADJOINT_TECHNIQUE_HORS_CATEGORIE','ADJOINT_TECHNIQUE_2EME_CATEGORIE','ADJOINT_TECHNIQUE_4EME_CATEGORIE','TECHNICIEN_PREMIER_GRADE','TECHNICIEN_DEUXIEME_GRADE','TECHNICIEN_TROISIEME_GRADE','TECHNICIEN_QUATRIEME_GRADE','AGENTS_A_CONTRAT','MEDECIN_GRADE_EXCEPTIONNEL','ADMINISTRATEUR_1ER_GRADE','ADMINISTRATEUR_2EME_GRADE','ADMINISTRATEUR_3EME_GRADE','REDACTEUR_1ER_GRADE','REDACTEUR_2EME_GRADE','REDACTEUR_3EME_GRADE','REDACTEUR_4EME_GRADE','ADJOINT_TECHNIQUE_GRADE_PRINCIPAL','ADJOINT_TECHNIQUE_1ER_GRADE','ADJOINT_ADMINISTRATIF_GRADE_PRINCIPAL','ADJOINT_ADMINISTRATIF_1ER_GRADE','INGENIEUR_EN_CHEF_GRADE_PRINCIPAL','INGENIEUR_EN_CHEF_PREMIER_GRADE','INGENIEUR_ETAT_GRADE_PRINCIPAL','INGENIEUR_ETAT_PREMIER_GRADE','ARCHITECTE_EN_CHEF_GRADE_PRINCIPAL','ARCHITECTE_PREMIER_GRADE') DEFAULT NULL,
  `initiative` int DEFAULT NULL,
  `lieu_naissance` varchar(255) DEFAULT NULL,
  `matricule` varchar(255) NOT NULL,
  `niveau_scolaire` enum('PRESCOLAIRE_PRIMAIRE','COLLEGE','LYCEE','FORMATION_PROFESSIONNELLE','ETUDES_SUPERIEURES') DEFAULT NULL,
  `nom` varchar(255) NOT NULL,
  `nombre_enfant` int DEFAULT NULL,
  `num_couverture_sociale` varchar(255) DEFAULT NULL,
  `observation1` text,
  `observation10` text,
  `observation11` text,
  `observation12` text,
  `observation13` text,
  `observation14` text,
  `observation15` text,
  `observation2` text,
  `observation3` text,
  `observation4` text,
  `observation5` text,
  `observation6` text,
  `observation7` text,
  `observation8` text,
  `observation9` text,
  `organisation` int DEFAULT NULL,
  `photo_url` varchar(255) DEFAULT NULL,
  `poste_occupe` enum('CHEF_DU_SERVICE','CHEF_DE_DIVISION','SOUS_DIRECTEUR','DIRECTEUR','DIRECTEUR_DU_CENTRE','DIRECTEUR_PROVINCIAL','DIRECTEUR_REGIONAL','CHEF_BUREAU_ADMINISTRATIF_TECHNIQUE','INSPECTEUR') DEFAULT NULL,
  `prenom` varchar(255) NOT NULL,
  `relations_travail` int DEFAULT NULL,
  `role_description` varchar(255) DEFAULT NULL,
  `salaire` double DEFAULT NULL,
  `service_population` int DEFAULT NULL,
  `sexe` enum('MASCULIN','FEMININ') DEFAULT NULL,
  `situation_administratif` varchar(255) DEFAULT NULL,
  `situation_famille` enum('CELIBATAIRE','MARIE','DIVORCE','VEUF') DEFAULT NULL,
  `specialisation` int DEFAULT NULL,
  `technique_execution` int DEFAULT NULL,
  `telephone` varchar(255) DEFAULT NULL,
  `tolerance_stress` int DEFAULT NULL,
  `etablissement_centre_id` bigint DEFAULT NULL,
  `prestation_id` bigint DEFAULT NULL,
  `programme_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- poste_profil
-- --------------------------------------------------------

CREATE TABLE `poste_profil` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `competences_requises` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `fonction` enum('DIRECTEUR','INSPECTEUR','SOUS_DIRECTEUR','CHEF_DE_DIVISION','CHEF_DE_SERVICE','DIRECTEUR_REGIONAL','DIRECTEUR_PROVINCIAL','DIRECTEUR_DU_CENTRE','RESPONSABLE_ADMINISTRATIF_FINANCIER','AGENT_SURVEILLANCE_SECURITE','ASSISTANT_SOCIAL','MEDECIN','INFIRMIER','PSYCHOLOGUE','EDUCATEUR','FORMATEUR','CHEF_BUREAU_ADMINISTRATIF_TECHNIQUE') DEFAULT NULL,
  `intitule` varchar(255) NOT NULL,
  `niveau_scolaire_requis` enum('PRESCOLAIRE_PRIMAIRE','COLLEGE','LYCEE','FORMATION_PROFESSIONNELLE','ETUDES_SUPERIEURES') DEFAULT NULL,
  `nombre_postes` int DEFAULT NULL,
  `nombre_pourvu` int DEFAULT NULL,
  `etablissement_centre_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- prestation
-- --------------------------------------------------------

CREATE TABLE `prestation` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `nom_ar` varchar(255) NOT NULL,
  `nom_fr` varchar(255) NOT NULL,
  `programme_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- prestation_beneficiaire
-- --------------------------------------------------------

CREATE TABLE `prestation_beneficiaire` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `date_debut` date DEFAULT NULL,
  `description_physique` text,
  `orientation` varchar(255) DEFAULT NULL,
  `piece_jointe_url` varchar(255) DEFAULT NULL,
  `service_interne` varchar(255) DEFAULT NULL,
  `statut_prestation` varchar(255) DEFAULT NULL,
  `beneficiaire_id` bigint NOT NULL,
  `etablissement_id` bigint DEFAULT NULL,
  `prestation_id` bigint DEFAULT NULL,
  `programme_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- programme
-- --------------------------------------------------------

CREATE TABLE `programme` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `nom_ar` varchar(255) NOT NULL,
  `nom_fr` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- province
-- --------------------------------------------------------

CREATE TABLE `province` (
  `id` bigint NOT NULL,
  `code` varchar(255) NOT NULL,
  `nom_ar` varchar(255) NOT NULL,
  `nom_fr` varchar(255) NOT NULL,
  `region_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- region
-- --------------------------------------------------------

CREATE TABLE `region` (
  `id` bigint NOT NULL,
  `code` varchar(255) NOT NULL,
  `nom_ar` varchar(255) NOT NULL,
  `nom_fr` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- situation_judiciaire
-- --------------------------------------------------------

CREATE TABLE `situation_judiciaire` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `description` text,
  `duree` varchar(255) DEFAULT NULL,
  `lieux` varchar(255) DEFAULT NULL,
  `peine` varchar(255) DEFAULT NULL,
  `peines_criminelles` varchar(255) DEFAULT NULL,
  `piece_jointe_url` varchar(255) DEFAULT NULL,
  `beneficiaire_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- situation_medicale
-- --------------------------------------------------------

CREATE TABLE `situation_medicale` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `certificat_url` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `historique_medicale` text,
  `medecin` varchar(255) DEFAULT NULL,
  `observation` text,
  `situation_medicale` varchar(255) DEFAULT NULL,
  `utilisation_medicament` varchar(255) DEFAULT NULL,
  `beneficiaire_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- situation_sociale
-- --------------------------------------------------------

CREATE TABLE `situation_sociale` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `date_violence` date DEFAULT NULL,
  `degre` varchar(255) DEFAULT NULL,
  `lieu_violence` varchar(255) DEFAULT NULL,
  `observation` text,
  `situation_difficulte` varchar(255) DEFAULT NULL,
  `source_violence` varchar(255) DEFAULT NULL,
  `type_violence` varchar(255) DEFAULT NULL,
  `violence_repetee` varchar(255) DEFAULT NULL,
  `beneficiaire_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- subvention
-- --------------------------------------------------------

CREATE TABLE `subvention` (
  `id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `updated_by` varchar(255) DEFAULT NULL,
  `convention_url` varchar(255) DEFAULT NULL,
  `date_debut` date DEFAULT NULL,
  `date_fin` date DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `montant` double NOT NULL,
  `statut` enum('EN_COURS','TERMINEE','SUSPENDUE','ANNULEE') DEFAULT NULL,
  `titre` varchar(255) NOT NULL,
  `etablissement_id` bigint DEFAULT NULL,
  `partenaire_id` bigint DEFAULT NULL,
  `programme_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- users
--
-- Includes reset_password_token / reset_password_token_expiry because
-- that's what the production table actually has right now (added back
-- when the SMTP-based auth flow was still in use). V2 drops both columns,
-- matching the User entity after the move to admin-set passwords.
-- --------------------------------------------------------

CREATE TABLE `users` (
  `id` binary(16) NOT NULL,
  `active` bit(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(255) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `prenom` varchar(255) NOT NULL,
  `reset_password_token` varchar(255) DEFAULT NULL,
  `reset_password_token_expiry` datetime(6) DEFAULT NULL,
  `role` enum('ROLE_ADMIN','ROLE_DELEGUE','ROLE_CHEF_SERVICE','ROLE_CHEF_DIVISION','ROLE_DIRECTEUR_CENTRALE','ROLE_RESPONSABLE_ALERTE','ROLE_RESPONSABLE_SIGNALEMENT','ROLE_ASSISTANTE_SOCIALE','ROLE_COORDINATION') NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `etablissement_centre_id` bigint DEFAULT NULL,
  `province_id` bigint DEFAULT NULL,
  `region_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- Primary keys / indexes
-- --------------------------------------------------------

ALTER TABLE `accompagnement`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKjxjif0ot7h1vyaw2nv8g7s7xn` (`beneficiaire_id`);

ALTER TABLE `beneficiaire`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_odfsi1qby6jm4ethko3b12iqg` (`cin`),
  ADD KEY `FKh0ftvatpxq7nqanwwmfn4fk6q` (`assistante_sociale_id`),
  ADD KEY `FK29wqvckd18eitk3igqeyqvehf` (`etablissement_centre_id`),
  ADD KEY `FKlm28xf7bbibs3n1sfxn55vt87` (`prestation_id`),
  ADD KEY `FKfjfktynk3g732ghuuyk2b6ai1` (`programme_id`);

ALTER TABLE `besoin_exprime`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK6gcp5s8da9vjqjol65l5kbg9a` (`beneficiaire_id`),
  ADD KEY `FKrhglgo6dj21q3mpx4jma0kabr` (`prestation_id`),
  ADD KEY `FK7glrac4f4wcm6jfnw9hhggkuw` (`programme_id`);

ALTER TABLE `dossier_scolaire`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK5009vwgxtw7t9qlnqd9y44wx5` (`beneficiaire_id`);

ALTER TABLE `etablissement_centre`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_dn4m8pe517g80offcedoygu16` (`code`),
  ADD KEY `FKo9gij01iwx82eanwt0hv57so4` (`province_id`),
  ADD KEY `FKm68wseyj5s939unlmvhfsy4xe` (`region_id`);

ALTER TABLE `etablissement_partenaire`
  ADD KEY `FKprb4nkssmkrbdf6yksc2tkaof` (`partenaire_id`),
  ADD KEY `FK5vq7n46ol7pl2t1k2hoh7q3gt` (`etablissement_id`);

ALTER TABLE `etablissement_prestation`
  ADD KEY `FKlcu7njne9t8mu9cla4aaedhjk` (`prestation_id`),
  ADD KEY `FKmg7lpjthc3diy7wwf4gm1i51x` (`etablissement_id`);

ALTER TABLE `etablissement_programme`
  ADD KEY `FK6ptfw20ql8p9795q2abwdmyq0` (`programme_id`),
  ADD KEY `FKa53x1icjsbecctinnn593r4rt` (`etablissement_id`);

ALTER TABLE `formation_continue`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKfqdkqcpls7j6gnt5hxa5khbtr` (`etablissement_centre_id`);

ALTER TABLE `formation_personnel`
  ADD KEY `FKgfu27tt5hiaoaek03swxmctdx` (`personnel_id`),
  ADD KEY `FK6tntwsl18q9rb1nwpwrro8ejh` (`formation_id`);

ALTER TABLE `organigramme`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKps89jpb4525k8cyc9dveme8q6` (`etablissement_centre_id`),
  ADD KEY `FK529pte31j1187as3hs3sjetw6` (`responsable_id`);

ALTER TABLE `partenaire`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKq90yaf5kogrcw53d0154odaoy` (`province_id`),
  ADD KEY `FKkx4ovyh7wsdnld6x6gklcs63l` (`region_id`);

ALTER TABLE `personnel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_jc2na90lnxlk27rpitegmarjc` (`matricule`),
  ADD KEY `FKmw8n1t40g6h12we85l0mtqfw` (`etablissement_centre_id`),
  ADD KEY `FK9bq24twejaupbx1i362p0joj7` (`prestation_id`),
  ADD KEY `FKs78hme1mpq3fcor9elofo2mvi` (`programme_id`);

ALTER TABLE `poste_profil`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK73gkqxm0jkkqtfl4xeyf2xhvo` (`etablissement_centre_id`);

ALTER TABLE `prestation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKdtctkqcmx7vvknugid877l5rq` (`programme_id`);

ALTER TABLE `prestation_beneficiaire`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKpvben6k8g3wbqigr5mbl6y31l` (`beneficiaire_id`),
  ADD KEY `FKs7ch8tn6s38vxhan4mqhngwuk` (`etablissement_id`),
  ADD KEY `FKeqc1oe5pmyvypyl2j5cxr1qfi` (`prestation_id`),
  ADD KEY `FKtagon4f37rpqrhivff3o6hhtk` (`programme_id`);

ALTER TABLE `programme`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `province`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_6k05k4x3elbtlqxrmsuere05q` (`code`),
  ADD KEY `FKc7qs0yyib7q7aeqek906g81cn` (`region_id`);

ALTER TABLE `region`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_kntnlvx8xwbfrg1flw2mnwa9v` (`code`);

ALTER TABLE `situation_judiciaire`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKfsho9tx440dpij0juu30mc99d` (`beneficiaire_id`);

ALTER TABLE `situation_medicale`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKkeqp8cmwncvscyldh5srd4cg6` (`beneficiaire_id`);

ALTER TABLE `situation_sociale`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK7h72mu7ylbhh0kubbi7t9ai51` (`beneficiaire_id`);

ALTER TABLE `subvention`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKdfuietg3qkebtvfude56wr91` (`etablissement_id`),
  ADD KEY `FK3yx5bmfppihudmupaa31lg8hv` (`partenaire_id`),
  ADD KEY `FKn4aldq260qumcgx9s32ltl9ls` (`programme_id`);

ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_6dotkott2kjsp8vw4d0m25fb7` (`email`),
  ADD KEY `FKpausyxyyn0qpbve8rqot7iptd` (`etablissement_centre_id`),
  ADD KEY `FKgwa16d8q1oqdpmh26ftpngynf` (`province_id`),
  ADD KEY `FKnakgjl7c8boaqsc3ifuhmyqrv` (`region_id`);

-- --------------------------------------------------------
-- Auto-increment
-- --------------------------------------------------------

ALTER TABLE `accompagnement` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `beneficiaire` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `besoin_exprime` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `dossier_scolaire` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `etablissement_centre` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `formation_continue` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `organigramme` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `partenaire` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `personnel` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `poste_profil` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `prestation` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `prestation_beneficiaire` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `programme` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `province` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `region` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `situation_judiciaire` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `situation_medicale` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `situation_sociale` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;
ALTER TABLE `subvention` MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------
-- Foreign keys
-- --------------------------------------------------------

ALTER TABLE `accompagnement`
  ADD CONSTRAINT `FKjxjif0ot7h1vyaw2nv8g7s7xn` FOREIGN KEY (`beneficiaire_id`) REFERENCES `beneficiaire` (`id`);

ALTER TABLE `beneficiaire`
  ADD CONSTRAINT `FK29wqvckd18eitk3igqeyqvehf` FOREIGN KEY (`etablissement_centre_id`) REFERENCES `etablissement_centre` (`id`),
  ADD CONSTRAINT `FKfjfktynk3g732ghuuyk2b6ai1` FOREIGN KEY (`programme_id`) REFERENCES `programme` (`id`),
  ADD CONSTRAINT `FKh0ftvatpxq7nqanwwmfn4fk6q` FOREIGN KEY (`assistante_sociale_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKlm28xf7bbibs3n1sfxn55vt87` FOREIGN KEY (`prestation_id`) REFERENCES `prestation` (`id`);

ALTER TABLE `besoin_exprime`
  ADD CONSTRAINT `FK6gcp5s8da9vjqjol65l5kbg9a` FOREIGN KEY (`beneficiaire_id`) REFERENCES `beneficiaire` (`id`),
  ADD CONSTRAINT `FK7glrac4f4wcm6jfnw9hhggkuw` FOREIGN KEY (`programme_id`) REFERENCES `programme` (`id`),
  ADD CONSTRAINT `FKrhglgo6dj21q3mpx4jma0kabr` FOREIGN KEY (`prestation_id`) REFERENCES `prestation` (`id`);

ALTER TABLE `dossier_scolaire`
  ADD CONSTRAINT `FK5009vwgxtw7t9qlnqd9y44wx5` FOREIGN KEY (`beneficiaire_id`) REFERENCES `beneficiaire` (`id`);

ALTER TABLE `etablissement_centre`
  ADD CONSTRAINT `FKm68wseyj5s939unlmvhfsy4xe` FOREIGN KEY (`region_id`) REFERENCES `region` (`id`),
  ADD CONSTRAINT `FKo9gij01iwx82eanwt0hv57so4` FOREIGN KEY (`province_id`) REFERENCES `province` (`id`);

ALTER TABLE `etablissement_partenaire`
  ADD CONSTRAINT `FK5vq7n46ol7pl2t1k2hoh7q3gt` FOREIGN KEY (`etablissement_id`) REFERENCES `etablissement_centre` (`id`),
  ADD CONSTRAINT `FKprb4nkssmkrbdf6yksc2tkaof` FOREIGN KEY (`partenaire_id`) REFERENCES `partenaire` (`id`);

ALTER TABLE `etablissement_prestation`
  ADD CONSTRAINT `FKlcu7njne9t8mu9cla4aaedhjk` FOREIGN KEY (`prestation_id`) REFERENCES `prestation` (`id`),
  ADD CONSTRAINT `FKmg7lpjthc3diy7wwf4gm1i51x` FOREIGN KEY (`etablissement_id`) REFERENCES `etablissement_centre` (`id`);

ALTER TABLE `etablissement_programme`
  ADD CONSTRAINT `FK6ptfw20ql8p9795q2abwdmyq0` FOREIGN KEY (`programme_id`) REFERENCES `programme` (`id`),
  ADD CONSTRAINT `FKa53x1icjsbecctinnn593r4rt` FOREIGN KEY (`etablissement_id`) REFERENCES `etablissement_centre` (`id`);

ALTER TABLE `formation_continue`
  ADD CONSTRAINT `FKfqdkqcpls7j6gnt5hxa5khbtr` FOREIGN KEY (`etablissement_centre_id`) REFERENCES `etablissement_centre` (`id`);

ALTER TABLE `formation_personnel`
  ADD CONSTRAINT `FK6tntwsl18q9rb1nwpwrro8ejh` FOREIGN KEY (`formation_id`) REFERENCES `formation_continue` (`id`),
  ADD CONSTRAINT `FKgfu27tt5hiaoaek03swxmctdx` FOREIGN KEY (`personnel_id`) REFERENCES `personnel` (`id`);

ALTER TABLE `organigramme`
  ADD CONSTRAINT `FK529pte31j1187as3hs3sjetw6` FOREIGN KEY (`responsable_id`) REFERENCES `personnel` (`id`),
  ADD CONSTRAINT `FKps89jpb4525k8cyc9dveme8q6` FOREIGN KEY (`etablissement_centre_id`) REFERENCES `etablissement_centre` (`id`);

ALTER TABLE `partenaire`
  ADD CONSTRAINT `FKkx4ovyh7wsdnld6x6gklcs63l` FOREIGN KEY (`region_id`) REFERENCES `region` (`id`),
  ADD CONSTRAINT `FKq90yaf5kogrcw53d0154odaoy` FOREIGN KEY (`province_id`) REFERENCES `province` (`id`);

ALTER TABLE `personnel`
  ADD CONSTRAINT `FK9bq24twejaupbx1i362p0joj7` FOREIGN KEY (`prestation_id`) REFERENCES `prestation` (`id`),
  ADD CONSTRAINT `FKmw8n1t40g6h12we85l0mtqfw` FOREIGN KEY (`etablissement_centre_id`) REFERENCES `etablissement_centre` (`id`),
  ADD CONSTRAINT `FKs78hme1mpq3fcor9elofo2mvi` FOREIGN KEY (`programme_id`) REFERENCES `programme` (`id`);

ALTER TABLE `poste_profil`
  ADD CONSTRAINT `FK73gkqxm0jkkqtfl4xeyf2xhvo` FOREIGN KEY (`etablissement_centre_id`) REFERENCES `etablissement_centre` (`id`);

ALTER TABLE `prestation`
  ADD CONSTRAINT `FKdtctkqcmx7vvknugid877l5rq` FOREIGN KEY (`programme_id`) REFERENCES `programme` (`id`);

ALTER TABLE `prestation_beneficiaire`
  ADD CONSTRAINT `FKeqc1oe5pmyvypyl2j5cxr1qfi` FOREIGN KEY (`prestation_id`) REFERENCES `prestation` (`id`),
  ADD CONSTRAINT `FKpvben6k8g3wbqigr5mbl6y31l` FOREIGN KEY (`beneficiaire_id`) REFERENCES `beneficiaire` (`id`),
  ADD CONSTRAINT `FKs7ch8tn6s38vxhan4mqhngwuk` FOREIGN KEY (`etablissement_id`) REFERENCES `etablissement_centre` (`id`),
  ADD CONSTRAINT `FKtagon4f37rpqrhivff3o6hhtk` FOREIGN KEY (`programme_id`) REFERENCES `programme` (`id`);

ALTER TABLE `province`
  ADD CONSTRAINT `FKc7qs0yyib7q7aeqek906g81cn` FOREIGN KEY (`region_id`) REFERENCES `region` (`id`);

ALTER TABLE `situation_judiciaire`
  ADD CONSTRAINT `FKfsho9tx440dpij0juu30mc99d` FOREIGN KEY (`beneficiaire_id`) REFERENCES `beneficiaire` (`id`);

ALTER TABLE `situation_medicale`
  ADD CONSTRAINT `FKkeqp8cmwncvscyldh5srd4cg6` FOREIGN KEY (`beneficiaire_id`) REFERENCES `beneficiaire` (`id`);

ALTER TABLE `situation_sociale`
  ADD CONSTRAINT `FK7h72mu7ylbhh0kubbi7t9ai51` FOREIGN KEY (`beneficiaire_id`) REFERENCES `beneficiaire` (`id`);

ALTER TABLE `subvention`
  ADD CONSTRAINT `FK3yx5bmfppihudmupaa31lg8hv` FOREIGN KEY (`partenaire_id`) REFERENCES `partenaire` (`id`),
  ADD CONSTRAINT `FKdfuietg3qkebtvfude56wr91` FOREIGN KEY (`etablissement_id`) REFERENCES `etablissement_centre` (`id`),
  ADD CONSTRAINT `FKn4aldq260qumcgx9s32ltl9ls` FOREIGN KEY (`programme_id`) REFERENCES `programme` (`id`);

ALTER TABLE `users`
  ADD CONSTRAINT `FKgwa16d8q1oqdpmh26ftpngynf` FOREIGN KEY (`province_id`) REFERENCES `province` (`id`),
  ADD CONSTRAINT `FKnakgjl7c8boaqsc3ifuhmyqrv` FOREIGN KEY (`region_id`) REFERENCES `region` (`id`),
  ADD CONSTRAINT `FKpausyxyyn0qpbve8rqot7iptd` FOREIGN KEY (`etablissement_centre_id`) REFERENCES `etablissement_centre` (`id`);

-- --------------------------------------------------------
-- Reference data (non-personal, universal/fixed catalogs)
-- --------------------------------------------------------

INSERT INTO `region` (`id`, `code`, `nom_ar`, `nom_fr`) VALUES
(13, '01', 'طنجة تطوان الحسيمة', 'Tanger-Tétouan-Al Hoceïma'),
(14, '02', 'الشرق', 'L\'Oriental'),
(15, '03', 'فاس مكناس', 'Fès-Meknès'),
(16, '04', 'الرباط سلا القنيطرة', 'Rabat-Salé-Kénitra'),
(17, '05', 'بني ملال خنيفرة', 'Béni Mellal-Khénifra'),
(18, '06', 'الدار البيضاء سطات', 'Casablanca-Settat'),
(19, '07', 'مراكش آسفي', 'Marrakech-Safi'),
(20, '08', 'درعة تافيلالت', 'Drâa-Tafilalet'),
(21, '09', 'سوس ماسة', 'Souss-Massa'),
(22, '10', 'كلميم واد نون', 'Guelmim-Oued Noun'),
(23, '11', 'العيون الساقية الحمراء', 'Laâyoune-Sakia El Hamra'),
(24, '12', 'الداخلة وادي الذهب', 'Dakhla-Oued Ed-Dahab');

INSERT INTO `province` (`id`, `code`, `nom_ar`, `nom_fr`, `region_id`) VALUES
(1, '01-01', 'طنجة أصيلة', 'Tanger-Assilah', 13),
(2, '01-02', 'فحص أنجرة', 'Fahs-Anjra', 13),
(3, '01-03', 'تطوان', 'Tétouan', 13),
(4, '01-04', 'المضيق الفنيدق', 'M\'Diq-Fnideq', 13),
(5, '01-05', 'شفشاون', 'Chefchaouen', 13),
(6, '01-06', 'العرائش', 'Larache', 13),
(7, '01-07', 'الحسيمة', 'Al Hoceïma', 13),
(8, '01-08', 'وزان', 'Ouezzane', 13),
(9, '02-01', 'وجدة أنجاد', 'Oujda-Angad', 14),
(10, '02-02', 'الناظور', 'Nador', 14),
(11, '02-03', 'الدريوش', 'Driouch', 14),
(12, '02-04', 'جرادة', 'Jerada', 14),
(13, '02-05', 'بركان', 'Berkane', 14),
(14, '02-06', 'تاوريرت', 'Taourirt', 14),
(15, '02-07', 'جرسيف', 'Guercif', 14),
(16, '02-08', 'فكيك', 'Figuig', 14),
(17, '03-01', 'فاس', 'Fès', 15),
(18, '03-02', 'مكناس', 'Meknès', 15),
(19, '03-03', 'الحاجب', 'El Hajeb', 15),
(20, '03-04', 'إفران', 'Ifrane', 15),
(21, '03-05', 'مولاي يعقوب', 'Moulay Yacoub', 15),
(22, '03-06', 'صفرو', 'Sefrou', 15),
(23, '03-07', 'بولمان', 'Boulemane', 15),
(24, '03-08', 'تازة', 'Taza', 15),
(25, '03-09', 'تاونات', 'Taounate', 15),
(26, '04-01', 'الرباط', 'Rabat', 16),
(27, '04-02', 'سلا', 'Salé', 16),
(28, '04-03', 'الصخيرات تمارة', 'Skhirate-Témara', 16),
(29, '04-04', 'القنيطرة', 'Kénitra', 16),
(30, '04-05', 'سيدي قاسم', 'Sidi Kacem', 16),
(31, '04-06', 'سيدي سليمان', 'Sidi Slimane', 16),
(32, '04-07', 'الخميسات', 'Khémisset', 16),
(33, '05-01', 'بني ملال', 'Béni Mellal', 17),
(34, '05-02', 'أزيلال', 'Azilal', 17),
(35, '05-03', 'الفقيه بن صالح', 'Fquih Ben Salah', 17),
(36, '05-04', 'خنيفرة', 'Khénifra', 17),
(37, '05-05', 'خريبكة', 'Khouribga', 17),
(38, '06-01', 'الدار البيضاء', 'Casablanca', 18),
(39, '06-02', 'المحمدية', 'Mohammédia', 18),
(40, '06-03', 'النواصر', 'Nouaceur', 18),
(41, '06-04', 'مديونة', 'Médiouna', 18),
(42, '06-05', 'بن سليمان', 'Benslimane', 18),
(43, '06-06', 'برشيد', 'Berrechid', 18),
(44, '06-07', 'سطات', 'Settat', 18),
(45, '06-08', 'الجديدة', 'El Jadida', 18),
(46, '06-09', 'سيدي بنور', 'Sidi Bennour', 18),
(47, '07-01', 'مراكش', 'Marrakech', 19),
(48, '07-02', 'الشيشاوة', 'Chichaoua', 19),
(49, '07-03', 'الحوز', 'Al Haouz', 19),
(50, '07-04', 'قلعة السراغنة', 'El Kelâa des Sraghna', 19),
(51, '07-05', 'الصويرة', 'Essaouira', 19),
(52, '07-06', 'الرحامنة', 'Rehamna', 19),
(53, '07-07', 'آسفي', 'Safi', 19),
(54, '07-08', 'اليوسفية', 'Youssoufia', 19),
(55, '08-01', 'الرشيدية', 'Errachidia', 20),
(56, '08-02', 'ورزازات', 'Ouarzazate', 20),
(57, '08-03', 'زاكورة', 'Zagora', 20),
(58, '08-04', 'تنغير', 'Tinghir', 20),
(59, '08-05', 'ميدلت', 'Midelt', 20),
(60, '09-01', 'أكادير إداوتنان', 'Agadir Ida-Outanane', 21),
(61, '09-02', 'إنزكان آيت ملول', 'Inezgane-Aït Melloul', 21),
(62, '09-03', 'الشتوكة آيت باها', 'Chtouka-Aït Baha', 21),
(63, '09-04', 'تارودانت', 'Taroudant', 21),
(64, '09-05', 'تزنيت', 'Tiznit', 21),
(65, '09-06', 'طاطا', 'Tata', 21),
(66, '10-01', 'كلميم', 'Guelmim', 22),
(67, '10-02', 'أسا الزاك', 'Assa-Zag', 22),
(68, '10-03', 'طانطان', 'Tan-Tan', 22),
(69, '10-04', 'سيدي إفني', 'Sidi Ifni', 22),
(70, '11-01', 'العيون', 'Laâyoune', 23),
(71, '11-02', 'بوجدور', 'Boujdour', 23),
(72, '11-03', 'طرفاية', 'Tarfaya', 23),
(73, '11-04', 'السمارة', 'Es-Semara', 23),
(74, '12-01', 'وادي الذهب', 'Oued Ed-Dahab (Dakhla)', 24),
(75, '12-02', 'أوسرد', 'Aousserd', 24);

INSERT INTO `programme` (`id`, `created_at`, `created_by`, `deleted`, `updated_at`, `updated_by`, `description`, `nom_ar`, `nom_fr`) VALUES
(1, '2026-09-24 11:28:54.350865', 'admin@entraide.ma', b'0', '2026-09-24 11:29:33.755309', 'admin@entraide.ma', 'Direction Regional / Provinciale', 'Direction Regional / Provinciale', 'Direction Regional / Provinciale'),
(2, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre d\'Education et de Formation', 'CEF', 'CEF'),
(3, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre de Formation par apprentissage', 'CFA', 'CFA'),
(4, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Jardin d\'Enfants', 'JE', 'JE'),
(5, '2022-02-10 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre pour Handicapés', 'CH', 'CH'),
(6, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre d\'Initiation Professionnelle', 'CIP', 'CIP'),
(7, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Unité de Protection de l\'Enfance', 'UPE', 'UPE'),
(8, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'SAMU Social', 'SS', 'SS'),
(9, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre de jour des Personnes Agées', 'CPA', 'CPA'),
(10, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Espace Multifonctionnel de la Femme', 'EMF', 'EMF'),
(11, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Espace Alphabétisation', 'EAlphabétisation', 'EAlphabétisation'),
(12, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Dar Talib', 'Dtalib', 'Dtalib'),
(13, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Dar Taliba', 'Dtaliba', 'Dtaliba'),
(14, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Maison d\'Enfants', 'ME', 'ME'),
(15, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Ecoute et Orientation', 'EO', 'EO'),
(16, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Education non formelle', 'ENF', 'ENF'),
(17, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Espace d\'Animation', 'EANIMATION', 'EANIMATION'),
(18, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre des Personnes Agées', 'CDPA', 'CDPA'),
(19, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Maison de prise en charge des enfants abandonnés', 'MPCEA', 'MPCEA'),
(20, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, NULL, 'CSLCVM', 'CSLCVM'),
(21, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre pour femmes en situation difficile', 'CFSD', 'CFSD'),
(22, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Dar oumouma', 'DO', 'DO'),
(23, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Dar Aljamiaat', 'DA', 'DA'),
(24, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Prise en charge des Enfants en situation difficile', 'PCESD', 'PCESD'),
(25, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Prise en charge des enfants de la rue', 'PCER', 'PCER'),
(26, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre pour Malades Mentaux', 'CMM', 'CMM'),
(27, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre pour enfants handicapés mentaux', 'CEHM', 'CEHM'),
(28, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, 'Centre d\'assistance sociale', 'CAS', 'CAS'),
(29, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, NULL, 'COAPH', 'COAPH'),
(30, '2022-02-09 00:00:00.000000', NULL, b'0', NULL, NULL, NULL, 'CAPE', 'CAPE');
