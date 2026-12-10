-- Free-text detail for "situation familiale" when the bénéficiaire form's
-- select is set to "Autre situation (à préciser)".
ALTER TABLE `beneficiaire` ADD COLUMN `situation_familiale_autre` varchar(255) DEFAULT NULL;
