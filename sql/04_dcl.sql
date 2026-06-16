-- =============================================================
-- 04_dcl.sql  |  Gym Membership & Workout Tracker
-- DCL: GRANT and REVOKE access control
-- NOTE: Run as a DBA / privileged user.
--       Replace 'trainer_role' and 'admin_role' with actual
--       Oracle roles/users that exist in your schema.
-- =============================================================

-- ----------------------------------------------------------------
-- Create roles (skip if they already exist in your DB)
-- ----------------------------------------------------------------
-- CREATE ROLE trainer_role;
-- CREATE ROLE admin_role;

-- ----------------------------------------------------------------
-- GRANTS to trainer_role
-- Trainers can view member details, log attendance and workouts
-- ----------------------------------------------------------------
GRANT SELECT                ON MEMBERS    TO trainer_role;
GRANT SELECT, INSERT        ON ATTENDANCE TO trainer_role;
GRANT SELECT, INSERT        ON WORKOUTS   TO trainer_role;

-- ----------------------------------------------------------------
-- GRANTS to admin_role
-- Admins have full control over payments
-- ----------------------------------------------------------------
GRANT ALL PRIVILEGES        ON PAYMENTS   TO admin_role;

-- ----------------------------------------------------------------
-- REVOKE: Trainers must NOT be able to delete member records
-- ----------------------------------------------------------------
REVOKE DELETE               ON MEMBERS    FROM trainer_role;
