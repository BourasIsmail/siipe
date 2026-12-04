-- matricule is no longer a required field on the personnel form; the
-- unique key (UK_jc2na90lnxlk27rpitegmarjc) is unaffected and still
-- allows any number of NULLs under MySQL's unique-index semantics.
ALTER TABLE `personnel`
  MODIFY COLUMN `matricule` varchar(255) NULL;
