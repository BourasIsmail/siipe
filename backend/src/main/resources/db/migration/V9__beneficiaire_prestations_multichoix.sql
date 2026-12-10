-- "Prestation" at bénéficiaire inscription becomes multi-choice: a
-- bénéficiaire can now be tied to several prestations instead of one.
CREATE TABLE `beneficiaire_prestation` (
  `beneficiaire_id` bigint NOT NULL,
  `prestation_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

ALTER TABLE `beneficiaire_prestation`
  ADD KEY `FK_benef_prest_beneficiaire` (`beneficiaire_id`),
  ADD KEY `FK_benef_prest_prestation` (`prestation_id`);

ALTER TABLE `beneficiaire_prestation`
  ADD CONSTRAINT `FK_benef_prest_beneficiaire` FOREIGN KEY (`beneficiaire_id`) REFERENCES `beneficiaire` (`id`),
  ADD CONSTRAINT `FK_benef_prest_prestation` FOREIGN KEY (`prestation_id`) REFERENCES `prestation` (`id`);

-- Carry over any existing single prestation per bénéficiaire before dropping
-- the old column.
INSERT INTO `beneficiaire_prestation` (`beneficiaire_id`, `prestation_id`)
SELECT `id`, `prestation_id` FROM `beneficiaire` WHERE `prestation_id` IS NOT NULL;

ALTER TABLE `beneficiaire` DROP FOREIGN KEY `FKlm28xf7bbibs3n1sfxn55vt87`;
ALTER TABLE `beneficiaire` DROP COLUMN `prestation_id`;
