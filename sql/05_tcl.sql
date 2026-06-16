-- =============================================================
-- 05_tcl.sql  |  Gym Membership & Workout Tracker
-- TCL: COMMIT, ROLLBACK, SAVEPOINT  (plain SQL only)
-- =============================================================

-- ----------------------------------------------------------------
-- Scenario 1: Successful payment — COMMIT after insert
-- ----------------------------------------------------------------
INSERT INTO PAYMENTS (payment_id, member_id, plan_id, amount_paid,
                      payment_date, payment_mode, status)
VALUES ('PY011', 'MB001', 'PL003', 7999.00, SYSDATE, 'UPI', 'Success');

COMMIT;

-- ----------------------------------------------------------------
-- Scenario 2: Payment insert that needs to be rolled back
--             (e.g. wrong amount entered — undo before committing)
-- ----------------------------------------------------------------
INSERT INTO PAYMENTS (payment_id, member_id, plan_id, amount_paid,
                      payment_date, payment_mode, status)
VALUES ('PY012', 'MB005', 'PL002', 9999.00, SYSDATE, 'Card', 'Pending');

-- Mistake noticed — roll back the wrong insert
ROLLBACK;

-- ----------------------------------------------------------------
-- Scenario 3: SAVEPOINT before bulk member inserts
--             If any insert is wrong, roll back only the batch
-- ----------------------------------------------------------------
SAVEPOINT before_bulk_insert;

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB011', 'Nikhil Roy', 24, 'Male', '9900001011', 'nikhil@mail.com',
        'PL002', 'TR001', SYSDATE, ADD_MONTHS(SYSDATE, 3), 'Active');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB012', 'Sara Thomas', 31, 'Female', '9900001012', 'sara@mail.com',
        'PL003', 'TR002', SYSDATE, ADD_MONTHS(SYSDATE, 12), 'Active');

-- If something looks wrong with the batch, run this to undo back to savepoint:
-- ROLLBACK TO SAVEPOINT before_bulk_insert;

-- All good — commit everything
COMMIT;

-- ----------------------------------------------------------------
-- Scenario 4: SAVEPOINT mid-transaction with partial rollback
--             Update a member plan, set a savepoint, then update
--             equipment — roll back only the equipment change
-- ----------------------------------------------------------------
UPDATE MEMBERS
SET    plan_id = 'PL003'
WHERE  member_id = 'MB009';

SAVEPOINT after_member_update;

UPDATE EQUIPMENT
SET    condition = 'Poor'
WHERE  equipment_id = 'EQ001';

-- Changed our mind about the equipment update — roll back to savepoint
ROLLBACK TO SAVEPOINT after_member_update;

-- Member update is still in effect — commit it
COMMIT;
