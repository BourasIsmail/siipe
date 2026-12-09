-- Imports the prestation catalog from the entraide_intramail_db reference
-- dump, linking each prestation to its matching programme by code. The
-- 13 prestations tied to the dump's "EPS" programme (foreign id 16) are
-- excluded: no programme in our seed data matches that code.

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Tapisserie', 'Tapisserie', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Tapisserie' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Tricot à  la main', 'Tricot à  la main', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Tricot à  la main' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Coupe moderne', 'Coupe moderne', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Coupe moderne' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Couture moderne', 'Couture moderne', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Couture moderne' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Informatique et Bureautique', 'Informatique et Bureautique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Informatique et Bureautique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'La poterie chinoise', 'La poterie chinoise', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'La poterie chinoise' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Broderie à  la machine', 'Broderie à  la machine', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Broderie à  la machine' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Broderie à  la main', 'Broderie à  la main', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Broderie à  la main' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Tricot à  la machine', 'Tricot à  la machine', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Tricot à  la machine' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Décoration sur le verre', 'Décoration sur le verre', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Décoration sur le verre' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Randa', 'Randa', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Randa' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Crochet', 'Crochet', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Crochet' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Education sanitaire', 'Education sanitaire', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Education sanitaire' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Fabrication des tentes traditionnellles', 'Fabrication des tentes traditionnellles', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Fabrication des tentes traditionnellles' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Education religieuse', 'Education religieuse', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Education religieuse' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Broderie Rbatie', 'Broderie Rbatie', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Broderie Rbatie' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Broderie Fassi', 'Broderie Fassi', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Broderie Fassi' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Travaux manuels', 'Travaux manuels', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Travaux manuels' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Coiffure moderne', 'Coiffure moderne', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Coiffure moderne' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Broderie Point Croix', 'Broderie Point Croix', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Broderie Point Croix' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Broderie Eddil', 'Broderie Eddil', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Broderie Eddil' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Soudure', 'Soudure', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Soudure' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Céramique', 'Céramique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Céramique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Esthétique', 'Esthétique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Esthétique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Bijouterie', 'Bijouterie', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Bijouterie' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Peinture sur tissu', 'Peinture sur tissu', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Peinture sur tissu' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Couture classique', 'Couture classique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Couture classique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Arts Ménagers', 'Arts Ménagers', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Arts Ménagers' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Confection', 'Confection', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Confection' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'confection de chaussures en cuir', 'confection de chaussures en cuir', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'confection de chaussures en cuir' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Broderie Tunisiene', 'Broderie Tunisiene', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Broderie Tunisiene' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Broderie Slaouie', 'Broderie Slaouie', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Broderie Slaouie' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Infographie', 'Infographie', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Infographie' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Préparation des gàteaux', 'Préparation des gàteaux', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Préparation des gàteaux' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Patisserie', 'Patisserie', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Patisserie' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Menuiserie', 'Menuiserie', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Menuiserie' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Forge', 'Forge', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Forge' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Entretien du matériel informatique', 'Entretien du matériel informatique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Entretien du matériel informatique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Formation des educatrices', 'Formation des educatrices', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Formation des educatrices' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Langues vivantes', 'Langues vivantes', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Langues vivantes' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Platre', 'Platre', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Platre' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Cuir', 'Cuir', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Cuir' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'coupe et couture moderne', 'coupe et couture moderne', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'coupe et couture moderne' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Décoration intérieur', 'Décoration intérieur', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Décoration intérieur' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Diagnostic mécanique', 'Diagnostic mécanique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Diagnostic mécanique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Agriculture', 'Agriculture', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Agriculture' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Education sportive', 'Education sportive', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Education sportive' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 2, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 2);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Mécanique automobile', 'Mécanique automobile', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Mécanique automobile' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Electricité Automobile', 'Electricité Automobile', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Electricité Automobile' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Menuiserie Bois', 'Menuiserie Bois', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Menuiserie Bois' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Menuiserie Aluminium', 'Menuiserie Aluminium', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Menuiserie Aluminium' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Tollerie', 'Tollerie', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Tollerie' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Electricité auto', 'Electricité auto', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Electricité auto' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Electricité batiment', 'Electricité batiment', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Electricité batiment' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Arts Ménagers', 'Arts Ménagers', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Arts Ménagers' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Hotellerie', 'Hotellerie', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Hotellerie' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Etage', 'Etage', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Etage' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Coiffure', 'Coiffure', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Coiffure' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Confection', 'Confection', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Confection' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Coupe', 'Coupe', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Coupe' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Couture', 'Couture', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Couture' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Chaine et trame', 'Chaine et trame', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Chaine et trame' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Informatique', 'Informatique', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Informatique' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Réparateur Radio-TV', 'Réparateur Radio-TV', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Réparateur Radio-TV' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Eléctricien d''entretien', 'Eléctricien d''entretien', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Eléctricien d''entretien' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Esthèticienne', 'Esthèticienne', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Esthèticienne' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Commis de Cuisine', 'Commis de Cuisine', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Commis de Cuisine' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Plombier sanitaire', 'Plombier sanitaire', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Plombier sanitaire' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Employé en plomberie sanitaire', 'Employé en plomberie sanitaire', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Employé en plomberie sanitaire' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Menuiserie batiment', 'Menuiserie batiment', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Menuiserie batiment' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Employé en menuiserie batiment', 'Employé en menuiserie batiment', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Employé en menuiserie batiment' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Mécanicien des moteurs Diesel', 'Mécanicien des moteurs Diesel', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Mécanicien des moteurs Diesel' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Informatique et Bureautique', 'Informatique et Bureautique', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Informatique et Bureautique' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Employé en Carrosserie', 'Employé en Carrosserie', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Employé en Carrosserie' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Tour', 'Tour', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Tour' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Réparation FRIGORISTE', 'Réparation FRIGORISTE', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Réparation FRIGORISTE' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'mécanique auto', 'mécanique auto', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'mécanique auto' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Soudure', 'Soudure', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Soudure' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Eléctricité de batiment', 'Eléctricité de batiment', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Eléctricité de batiment' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Couture moderne', 'Couture moderne', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Couture moderne' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Arts ménagers', 'Arts ménagers', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Arts ménagers' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Education sportive', 'Education sportive', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Education sportive' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Médiation sociale et familiale', 'Médiation sociale et familiale', 3, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Médiation sociale et familiale' AND `programme_id` = 3);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Plage braille', 'Plage braille', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Plage braille' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Déambulateur fixe', 'Déambulateur fixe', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Déambulateur fixe' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'canne', 'canne', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'canne' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Coussin à air anti escarre avec couverture	', 'Coussin à air anti escarre avec couverture	', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Coussin à air anti escarre avec couverture	' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Béquille	', 'Béquille	', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Béquille	' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Fauteuil roulant pliable pour enfants	', 'Fauteuil roulant pliable pour enfants	', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Fauteuil roulant pliable pour enfants	' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Fauteuil roulant pliable pour adultes	', 'Fauteuil roulant pliable pour adultes	', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Fauteuil roulant pliable pour adultes	' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Fauteuil roulant percée- acier inoxydable pour adu...	', 'Fauteuil roulant percée- acier inoxydable pour adu...	', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Fauteuil roulant percée- acier inoxydable pour adu...	' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Fauteuil roulant électrique	', 'Fauteuil roulant électrique	', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Fauteuil roulant électrique	' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Activite generatrice de revenu(AGR)', 'Activite generatrice de revenu(AGR)', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Activite generatrice de revenu(AGR)' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'aide alimentaire', 'aide alimentaire', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'aide alimentaire' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Attestation d’Handicap', 'Attestation d’Handicap', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Attestation d’Handicap' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 29, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 29);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Kinésithérapie', 'Kinésithérapie', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Kinésithérapie' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Education specialisée', 'Education specialisée', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Education specialisée' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orthophonie', 'Orthophonie', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orthophonie' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Psychomotricite', 'Psychomotricite', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Psychomotricite' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Restauration', 'Restauration', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Restauration' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Transport', 'Transport', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Transport' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ergothrapie', 'Ergothrapie', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ergothrapie' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Employabilité inclusive  en milieu protégé ', 'Employabilité inclusive  en milieu protégé ', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Employabilité inclusive  en milieu protégé ' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Education sportive', 'Education sportive', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Education sportive' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 5, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 5);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau primaire-', 'appui à la scolarisation -niveau primaire-', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau primaire-' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau préscolaire-', 'appui à la scolarisation -niveau préscolaire-', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau préscolaire-' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau collège -', 'appui à la scolarisation -niveau collège -', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau collège -' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau lycée -', 'appui à la scolarisation -niveau lycée -', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau lycée -' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau universitaire-', 'appui à la scolarisation -niveau universitaire-', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau universitaire-' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Hébergement', 'Hébergement', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Hébergement' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Education sportive', 'Education sportive', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Education sportive' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Médiation sociale et familiale', 'Médiation sociale et familiale', 12, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Médiation sociale et familiale' AND `programme_id` = 12);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau primaire-', 'appui à la scolarisation -niveau primaire-', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau primaire-' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau préscolaire-', 'appui à la scolarisation -niveau préscolaire-', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau préscolaire-' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau collège -', 'appui à la scolarisation -niveau collège -', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau collège -' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau lycée -', 'appui à la scolarisation -niveau lycée -', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau lycée -' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'appui à la scolarisation -niveau universitaire-', 'appui à la scolarisation -niveau universitaire-', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'appui à la scolarisation -niveau universitaire-' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Hébergement', 'Hébergement', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Hébergement' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Education sportive', 'Education sportive', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Education sportive' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Médiation sociale et familiale', 'Médiation sociale et familiale', 13, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Médiation sociale et familiale' AND `programme_id` = 13);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Médiation sociale et familiale', 'Médiation sociale et familiale', 30, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Médiation sociale et familiale' AND `programme_id` = 30);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Médiation sociale et familiale', 'Médiation sociale et familiale', 7, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Médiation sociale et familiale' AND `programme_id` = 7);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Médiation sociale et familiale', 'Médiation sociale et familiale', 10, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Médiation sociale et familiale' AND `programme_id` = 10);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Orientation', 'Orientation', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Orientation' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Ecoute', 'Ecoute', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Ecoute' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Appui et accompagnement psychologique', 'Appui et accompagnement psychologique', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Appui et accompagnement psychologique' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement médical', 'Accompagnement médical', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement médical' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  juridique', 'Accompagnement  juridique', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  juridique' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  social', 'Accompagnement  social', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  social' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  économique', 'Accompagnement  économique', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  économique' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Accompagnement  administratif', 'Accompagnement  administratif', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Accompagnement  administratif' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Sensibilisation', 'Sensibilisation', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Sensibilisation' AND `programme_id` = 28);

INSERT INTO `prestation` (`nom_fr`, `nom_ar`, `programme_id`, `deleted`, `created_at`)
SELECT 'Médiation sociale et familiale', 'Médiation sociale et familiale', 28, b'0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM `prestation` WHERE `nom_fr` = 'Médiation sociale et familiale' AND `programme_id` = 28);
