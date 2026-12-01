-- The email-based activation/reset flow was removed (admin now sets
-- passwords directly) — these two columns are no longer read or written
-- anywhere in the codebase.
ALTER TABLE `users`
  DROP COLUMN `reset_password_token`,
  DROP COLUMN `reset_password_token_expiry`;
