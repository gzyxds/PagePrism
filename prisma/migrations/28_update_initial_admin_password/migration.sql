-- Update the initial admin account password from the legacy default ("umami")
-- to the new default ("admin123456").
-- Only rows still using the legacy hash are updated, so a password already
-- changed by the user is never overwritten.
UPDATE "user"
SET password = '$2b$10$rfw75CGCZTCOQXT/nyoIWuK3BnJucKHrBpmw/H2tPUqQF7UIL9k4a'
WHERE username = 'admin'
  AND password = '$2b$10$BUli0c.muyCW1ErNJc3jL.vFRFtFJWrT8/GcR4A.sUdCznaXiqFXa';
