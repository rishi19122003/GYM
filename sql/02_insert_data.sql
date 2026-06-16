-- =============================================================
-- 02_insert_data.sql  |  Gym Membership & Workout Tracker
-- DML: INSERT sample data
-- =============================================================

-- ----------------------------------------------------------------
-- PLANS (3 records)
-- ----------------------------------------------------------------
INSERT INTO PLANS VALUES ('PL001', 'Basic',    1,  999.00, 10);
INSERT INTO PLANS VALUES ('PL002', 'Standard', 3, 2499.00, 20);
INSERT INTO PLANS VALUES ('PL003', 'Premium',  12, 7999.00, 999);
COMMIT;

-- ----------------------------------------------------------------
-- TRAINERS (4 records)
-- ----------------------------------------------------------------
INSERT INTO TRAINERS VALUES ('TR001', 'Arjun Mehta',    'Cardio',   5, '9810001111');
INSERT INTO TRAINERS VALUES ('TR002', 'Priya Sharma',   'Strength', 8, '9820002222');
INSERT INTO TRAINERS VALUES ('TR003', 'Kavita Nair',    'Yoga',     6, '9830003333');
INSERT INTO TRAINERS VALUES ('TR004', 'Rohit Verma',    'Zumba',    3, '9840004444');
COMMIT;

-- ----------------------------------------------------------------
-- MEMBERS (10 records — mix of plans/trainers, some expired)
-- ----------------------------------------------------------------
INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB001','Rahul Gupta',   28,'Male',  '9900001001','rahul@mail.com',
        'PL003','TR001', DATE '2025-01-10', DATE '2026-01-10','Active');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB002','Sneha Patel',   25,'Female','9900001002','sneha@mail.com',
        'PL002','TR002', DATE '2025-03-05', DATE '2025-06-05','Expired');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB003','Amit Kumar',    32,'Male',  '9900001003','amit@mail.com',
        'PL001','TR003', DATE '2025-05-01', DATE '2025-06-01','Expired');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB004','Divya Joshi',   22,'Female','9900001004','divya@mail.com',
        'PL003','TR004', DATE '2025-06-01', DATE '2026-06-01','Active');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB005','Karan Singh',   30,'Male',  '9900001005','karan@mail.com',
        'PL002','TR001', DATE '2025-04-15', DATE '2025-07-15','Active');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB006','Pooja Reddy',   27,'Female','9900001006','pooja@mail.com',
        'PL001','TR002', DATE '2025-05-20', DATE '2025-06-20','Suspended');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB007','Vikram Rao',    35,'Male',  '9900001007','vikram@mail.com',
        'PL003','TR003', DATE '2025-02-01', DATE '2026-02-01','Active');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB008','Anita Iyer',    29,'Female','9900001008','anita@mail.com',
        'PL002','TR004', DATE '2025-03-10', DATE '2025-06-10','Expired');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB009','Suresh Babu',   40,'Male',  '9900001009','suresh@mail.com',
        'PL001','TR001', DATE '2025-06-01', DATE '2025-07-01','Active');

INSERT INTO MEMBERS (member_id, member_name, age, gender, contact_number, email,
                     plan_id, trainer_id, join_date, expiry_date, status)
VALUES ('MB010','Meena Das',     26,'Female','9900001010','meena@mail.com',
        'PL003','TR002', DATE '2025-01-15', DATE '2026-01-15','Active');

COMMIT;

-- ----------------------------------------------------------------
-- ATTENDANCE (20 records)
-- ----------------------------------------------------------------
INSERT INTO ATTENDANCE VALUES ('AT001','MB001', DATE '2025-06-01' + (8/24), DATE '2025-06-01' + (10/24));
INSERT INTO ATTENDANCE VALUES ('AT002','MB001', DATE '2025-06-03' + (7/24), DATE '2025-06-03' + (9/24));
INSERT INTO ATTENDANCE VALUES ('AT003','MB002', DATE '2025-05-10' + (9/24), DATE '2025-05-10' + (11/24));
INSERT INTO ATTENDANCE VALUES ('AT004','MB003', DATE '2025-05-15' + (6/24), DATE '2025-05-15' + (8/24));
INSERT INTO ATTENDANCE VALUES ('AT005','MB004', DATE '2025-06-02' + (7/24), DATE '2025-06-02' + (9/24));
INSERT INTO ATTENDANCE VALUES ('AT006','MB004', DATE '2025-06-05' + (8/24), DATE '2025-06-05' + (10/24));
INSERT INTO ATTENDANCE VALUES ('AT007','MB005', DATE '2025-06-01' + (6/24), DATE '2025-06-01' + (8/24));
INSERT INTO ATTENDANCE VALUES ('AT008','MB005', DATE '2025-06-04' + (6/24), DATE '2025-06-04' + (8/24));
INSERT INTO ATTENDANCE VALUES ('AT009','MB007', DATE '2025-06-06' + (7/24), DATE '2025-06-06' + (9/24));
INSERT INTO ATTENDANCE VALUES ('AT010','MB007', DATE '2025-06-08' + (8/24), DATE '2025-06-08' + (10/24));
INSERT INTO ATTENDANCE VALUES ('AT011','MB008', DATE '2025-05-20' + (9/24), DATE '2025-05-20' + (11/24));
INSERT INTO ATTENDANCE VALUES ('AT012','MB009', DATE '2025-06-09' + (7/24), DATE '2025-06-09' + (9/24));
INSERT INTO ATTENDANCE VALUES ('AT013','MB010', DATE '2025-06-02' + (8/24), DATE '2025-06-02' + (10/24));
INSERT INTO ATTENDANCE VALUES ('AT014','MB010', DATE '2025-06-07' + (7/24), DATE '2025-06-07' + (9/24));
INSERT INTO ATTENDANCE VALUES ('AT015','MB001', DATE '2025-06-10' + (7/24), DATE '2025-06-10' + (9/24));
INSERT INTO ATTENDANCE VALUES ('AT016','MB004', DATE '2025-06-11' + (8/24), DATE '2025-06-11' + (10/24));
INSERT INTO ATTENDANCE VALUES ('AT017','MB005', DATE '2025-06-09' + (6/24), DATE '2025-06-09' + (8/24));
INSERT INTO ATTENDANCE VALUES ('AT018','MB007', DATE '2025-06-12' + (7/24), DATE '2025-06-12' + (9/24));
INSERT INTO ATTENDANCE VALUES ('AT019','MB010', DATE '2025-06-13' + (8/24), DATE '2025-06-13' + (10/24));
INSERT INTO ATTENDANCE VALUES ('AT020','MB009', DATE '2025-06-14' + (7/24), DATE '2025-06-14' + (9/24));
COMMIT;

-- ----------------------------------------------------------------
-- WORKOUTS (15 records)
-- ----------------------------------------------------------------
INSERT INTO WORKOUTS VALUES ('WK001','MB001','TR001','Cardio',   DATE '2025-06-01',45, 420);
INSERT INTO WORKOUTS VALUES ('WK002','MB001','TR001','Cardio',   DATE '2025-06-03',50, 470);
INSERT INTO WORKOUTS VALUES ('WK003','MB002','TR002','Strength', DATE '2025-05-10',60, 310);
INSERT INTO WORKOUTS VALUES ('WK004','MB003','TR003','Yoga',     DATE '2025-05-15',40, 180);
INSERT INTO WORKOUTS VALUES ('WK005','MB004','TR004','Zumba',    DATE '2025-06-02',55, 390);
INSERT INTO WORKOUTS VALUES ('WK006','MB004','TR004','Zumba',    DATE '2025-06-05',50, 360);
INSERT INTO WORKOUTS VALUES ('WK007','MB005','TR001','Cardio',   DATE '2025-06-01',60, 510);
INSERT INTO WORKOUTS VALUES ('WK008','MB005','TR001','Cardio',   DATE '2025-06-04',45, 400);
INSERT INTO WORKOUTS VALUES ('WK009','MB007','TR003','Yoga',     DATE '2025-06-06',60, 200);
INSERT INTO WORKOUTS VALUES ('WK010','MB007','TR003','Yoga',     DATE '2025-06-08',60, 210);
INSERT INTO WORKOUTS VALUES ('WK011','MB008','TR002','Strength', DATE '2025-05-20',75, 340);
INSERT INTO WORKOUTS VALUES ('WK012','MB009','TR001','Cardio',   DATE '2025-06-09',30, 280);
INSERT INTO WORKOUTS VALUES ('WK013','MB010','TR002','Strength', DATE '2025-06-02',90, 450);
INSERT INTO WORKOUTS VALUES ('WK014','MB010','TR002','Strength', DATE '2025-06-07',85, 430);
INSERT INTO WORKOUTS VALUES ('WK015','MB004','TR003','Yoga',     DATE '2025-06-11',40, 190);
COMMIT;

-- ----------------------------------------------------------------
-- PAYMENTS (10 records)
-- ----------------------------------------------------------------
INSERT INTO PAYMENTS VALUES ('PY001','MB001','PL003',7999.00, DATE '2025-01-10','Card',   'Success');
INSERT INTO PAYMENTS VALUES ('PY002','MB002','PL002',2499.00, DATE '2025-03-05','UPI',    'Success');
INSERT INTO PAYMENTS VALUES ('PY003','MB003','PL001', 999.00, DATE '2025-05-01','Cash',   'Success');
INSERT INTO PAYMENTS VALUES ('PY004','MB004','PL003',7999.00, DATE '2025-06-01','Card',   'Success');
INSERT INTO PAYMENTS VALUES ('PY005','MB005','PL002',2499.00, DATE '2025-04-15','UPI',    'Success');
INSERT INTO PAYMENTS VALUES ('PY006','MB007','PL003',7999.00, DATE '2025-02-01','Card',   'Success');
INSERT INTO PAYMENTS VALUES ('PY007','MB008','PL002',2499.00, DATE '2025-03-10','Cash',   'Success');
INSERT INTO PAYMENTS VALUES ('PY008','MB009','PL001', 999.00, DATE '2025-06-01','UPI',    'Success');
INSERT INTO PAYMENTS VALUES ('PY009','MB010','PL003',7999.00, DATE '2025-01-15','Card',   'Success');
INSERT INTO PAYMENTS VALUES ('PY010','MB005','PL002',2499.00, DATE '2024-12-01','UPI',    'Failed');
COMMIT;

-- ----------------------------------------------------------------
-- EQUIPMENT (5 records)
-- ----------------------------------------------------------------
INSERT INTO EQUIPMENT VALUES ('EQ001','Treadmill',       5, 'Good', DATE '2025-03-01');
INSERT INTO EQUIPMENT VALUES ('EQ002','Dumbbells Set',   10,'Good', DATE '2025-04-15');
INSERT INTO EQUIPMENT VALUES ('EQ003','Yoga Mat',        20,'Good', DATE '2025-01-10');
INSERT INTO EQUIPMENT VALUES ('EQ004','Resistance Band', 15,'Fair', DATE '2024-12-20');
INSERT INTO EQUIPMENT VALUES ('EQ005','Stationary Cycle', 4,'Poor', DATE '2024-10-05');
COMMIT;
