-- =============================================================
-- 08_aggregations.sql  |  Gym Membership & Workout Tracker
-- Aggregation queries
-- =============================================================

-- ----------------------------------------------------------------
-- Query 1: Total revenue from successful payments
-- ----------------------------------------------------------------
SELECT  SUM(amount_paid)   AS total_revenue,
        COUNT(payment_id)  AS total_transactions,
        AVG(amount_paid)   AS avg_transaction
FROM    PAYMENTS
WHERE   status = 'Success';

-- ----------------------------------------------------------------
-- Query 2: Plan-wise member count
-- ----------------------------------------------------------------
SELECT  p.plan_name,
        COUNT(m.member_id) AS total_members
FROM    MEMBERS m
JOIN    PLANS   p USING (plan_id)
GROUP BY p.plan_name
ORDER BY total_members DESC;

-- ----------------------------------------------------------------
-- Query 3: Average calories burnt per workout type
--          (only types where average > 300)
-- ----------------------------------------------------------------
SELECT  workout_type,
        ROUND(AVG(calories_burnt), 2) AS avg_calories,
        COUNT(*)                       AS total_sessions
FROM    WORKOUTS
GROUP BY workout_type
HAVING  AVG(calories_burnt) > 300
ORDER BY avg_calories DESC;

-- ----------------------------------------------------------------
-- Query 4: Monthly attendance count
-- ----------------------------------------------------------------
SELECT  TO_CHAR(check_in, 'MON-YYYY') AS month,
        COUNT(*)                       AS total_visits
FROM    ATTENDANCE
GROUP BY TO_CHAR(check_in, 'MON-YYYY')
ORDER BY MIN(check_in);   -- chronological order, not alphabetical

-- ----------------------------------------------------------------
-- Query 5: Trainer-wise total workout duration (descending)
-- ----------------------------------------------------------------
SELECT  t.trainer_name,
        t.specialization,
        SUM(w.duration_mins)  AS total_mins,
        COUNT(w.workout_id)   AS total_sessions
FROM    WORKOUTS w
JOIN    TRAINERS t USING (trainer_id)
GROUP BY t.trainer_name, t.specialization
ORDER BY total_mins DESC;
