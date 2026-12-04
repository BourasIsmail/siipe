-- Personnel is now linked directly to a province, independent of
-- etablissement_centre (which is optional) — scoping for province/region
-- scoped roles otherwise breaks for any personnel without a centre.
ALTER TABLE `personnel`
  ADD COLUMN `province_id` bigint DEFAULT NULL,
  ADD CONSTRAINT `FK_personnel_province` FOREIGN KEY (`province_id`) REFERENCES `province` (`id`);

-- Backfill existing personnel from their linked établissement's province,
-- so none of them end up invisible to province/region-scoped roles.
UPDATE `personnel` p
JOIN `etablissement_centre` e ON p.`etablissement_centre_id` = e.`id`
SET p.`province_id` = e.`province_id`
WHERE p.`province_id` IS NULL AND e.`province_id` IS NOT NULL;
