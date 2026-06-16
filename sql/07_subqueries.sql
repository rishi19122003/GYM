-- =============================================================
-- 07_subqueries.sql  |  Gym Membership & Workout Tracker
-- Subquery-based queries
-- =============================================================

-- ----------------------------------------------------------------
-- Query 1: Members whose plan has expired (expiry_date < SYSDATE)
-- ----------------------------------------------------------------
SELECT  member_id,
        member_name,
        expiry_date,
        status
FROM    MEMBERS
WHERE   member_id IN (
            SELECT member_id
            FROM   MEMBERS
            WHERE  expiry_date < SYSDATE
        )
ORDER BY expiry_date;

-- ----------------------------------------------------------------
-- Query 2: Members who paid more than the average payment amount
-- ----------------------------------------------------------------
SELECT  m.member_id,
        m.member_name,
        py.amount_paid,
        py.payment_date
FROM    PAYMENTS py
JOIN    MEMBERS  m ON py.member_id = m.member_id
WHERE   py.amount_paid > (
            SELECT AVG(amount_paid)
            FROM   PAYMENTS
            WHERE  status = 'Success'
        )
  AND   py.status = 'Success'
ORDER BY py.amount_paid DESC;

-- ----------------------------------------------------------------
-- Query 3: Trainer who has trained the maximum number of members
-- ----------------------------------------------------------------
SELECT  trainer_id,
        trainer_name,
        specialization,
        total_members_trained
FROM (
    SELECT  t.trainer_id,
            t.trainer_name,
            t.specialization,
            COUNT(DISTINCT w.member_id) AS total_members_trained,
            RANK() OVER (ORDER BY COUNT(DISTINCT w.member_id) DESC) AS rnk
    FROM    TRAINERS t
    JOIN    WORKOUTS w ON t.trainer_id = w.trainer_id
    GROUP BY t.trainer_id, t.trainer_name, t.specialization
)
WHERE rnk = 1;

-- ----------------------------------------------------------------
-- Query 4: Members who have NOT attended the gym in the last 30 days
-- ----------------------------------------------------------------
SELECT  member_id,
        member_name,
        status
FROM    MEMBERS
WHERE   status    = 'Active'
  AND   member_id NOT IN (
            SELECT DISTINCT member_id
            FROM   ATTENDANCE
            WHERE  check_in >= SYSDATE - 30
        )
ORDER BY member_name;

-- ----------------------------------------------------------------
-- Query 5: Members enrolled in the most expensive plan
-- ----------------------------------------------------------------
SELECT  m.member_id,
        m.member_name,
        p.plan_name,
        p.price
FROM    MEMBERS m
JOIN    PLANS   p ON m.plan_id = p.plan_id
WHERE   m.plan_id = (
            SELECT plan_id
            FROM   PLANS
            WHERE  price = (SELECT MAX(price) FROM PLANS)
        )
ORDER BY m.member_name;
