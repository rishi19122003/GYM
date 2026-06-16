-- =============================================================
-- 06_joins.sql  |  Gym Membership & Workout Tracker
-- JOIN queries
-- =============================================================

-- ----------------------------------------------------------------
-- Query 1: INNER JOIN
-- Active members with their plan name and trainer name
-- ----------------------------------------------------------------
SELECT  m.member_id,
        m.member_name,
        p.plan_name,
        t.trainer_name,
        m.expiry_date
FROM    MEMBERS  m
JOIN    PLANS    p ON m.plan_id    = p.plan_id
JOIN    TRAINERS t ON m.trainer_id = t.trainer_id
WHERE   m.status = 'Active'
ORDER BY m.member_name;

-- ----------------------------------------------------------------
-- Query 2: LEFT JOIN
-- All members — NULL attendance means they never visited the gym
-- ----------------------------------------------------------------
SELECT  m.member_id,
        m.member_name,
        m.status,
        a.attendance_id,
        a.check_in
FROM    MEMBERS    m
LEFT JOIN ATTENDANCE a ON m.member_id = a.member_id
ORDER BY a.attendance_id NULLS FIRST;   -- never-visited appear at top

-- ----------------------------------------------------------------
-- Query 3: SELF JOIN
-- Members who joined on the same date as another member
-- ----------------------------------------------------------------
SELECT  m1.member_id   AS member1_id,
        m1.member_name AS member1_name,
        m2.member_id   AS member2_id,
        m2.member_name AS member2_name,
        m1.join_date
FROM    MEMBERS m1
JOIN    MEMBERS m2
    ON  TRUNC(m1.join_date) = TRUNC(m2.join_date)
   AND  m1.member_id       < m2.member_id   -- avoid duplicates and self-match
ORDER BY m1.join_date;

-- ----------------------------------------------------------------
-- Query 4: 3-TABLE JOIN
-- Member name, workout type, trainer name, calories burnt
-- ----------------------------------------------------------------
SELECT  m.member_name,
        w.workout_type,
        t.trainer_name,
        w.calories_burnt,
        w.workout_date,
        w.duration_mins
FROM    WORKOUTS w
JOIN    MEMBERS  m ON w.member_id  = m.member_id
JOIN    TRAINERS t ON w.trainer_id = t.trainer_id
ORDER BY w.workout_date DESC;

-- ----------------------------------------------------------------
-- Query 5: FULL OUTER JOIN
-- All members and all payments — unmatched rows show NULLs
-- ----------------------------------------------------------------
SELECT  m.member_id,
        m.member_name,
        py.payment_id,
        py.amount_paid,
        py.payment_date,
        py.status  AS payment_status
FROM    MEMBERS  m
FULL OUTER JOIN PAYMENTS py ON m.member_id = py.member_id
ORDER BY m.member_id NULLS LAST;
