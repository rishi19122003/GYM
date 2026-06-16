-- =============================================================
-- 03_update_delete.sql  |  Gym Membership & Workout Tracker
-- DML: UPDATE and DELETE operations
-- =============================================================

-- ----------------------------------------------------------------
-- UPDATE 1: Mark members as 'Expired' where expiry_date has passed
-- ----------------------------------------------------------------
UPDATE MEMBERS
SET    status = 'Expired'
WHERE  expiry_date < SYSDATE
  AND  status     = 'Active';

COMMIT;

-- ----------------------------------------------------------------
-- UPDATE 2: Downgrade equipment condition from 'Good' to 'Fair'
--           for equipment not serviced in over 6 months
-- ----------------------------------------------------------------
UPDATE EQUIPMENT
SET    condition = 'Fair'
WHERE  condition     = 'Good'
  AND  last_serviced < ADD_MONTHS(SYSDATE, -6);

COMMIT;

-- ----------------------------------------------------------------
-- UPDATE 3: Upgrade member MB003 from Basic to Premium plan
--           and extend expiry by 12 months
-- ----------------------------------------------------------------
UPDATE MEMBERS
SET    plan_id     = 'PL003',
       expiry_date = ADD_MONTHS(join_date, 12)
WHERE  member_id = 'MB003'
  AND  plan_id   = 'PL001';

COMMIT;

-- ----------------------------------------------------------------
-- DELETE 1: Remove suspended members who have no payment records
-- ----------------------------------------------------------------
DELETE FROM MEMBERS
WHERE status = 'Suspended'
  AND member_id NOT IN (
      SELECT DISTINCT member_id FROM PAYMENTS
  );

COMMIT;

-- ----------------------------------------------------------------
-- DELETE 2: Remove failed payment records older than 6 months
-- ----------------------------------------------------------------
DELETE FROM PAYMENTS
WHERE status       = 'Failed'
  AND payment_date < ADD_MONTHS(SYSDATE, -6);

COMMIT;
