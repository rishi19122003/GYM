-- =============================================================
-- 01_create_tables.sql  |  Gym Membership & Workout Tracker
-- DDL: CREATE TABLE statements
-- =============================================================

-- Drop tables in reverse FK dependency order (safe re-run)
BEGIN
    FOR t IN (
        SELECT table_name FROM user_tables
        WHERE table_name IN ('PAYMENTS','WORKOUTS','ATTENDANCE','MEMBERS','EQUIPMENT','TRAINERS','PLANS')
    ) LOOP
        EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS';
    END LOOP;
END;
/

-- ----------------------------------------------------------------
-- Table 1: PLANS
-- ----------------------------------------------------------------
CREATE TABLE PLANS (
    plan_id         VARCHAR2(10)    PRIMARY KEY,
    plan_name       VARCHAR2(20)    NOT NULL,
    duration_months NUMBER(2)       NOT NULL,
    price           NUMBER(8,2)     NOT NULL,
    max_workouts    NUMBER(3)       NOT NULL,
    CONSTRAINT chk_plan_name CHECK (plan_name IN ('Basic', 'Standard', 'Premium'))
);

-- ----------------------------------------------------------------
-- Table 2: TRAINERS
-- ----------------------------------------------------------------
CREATE TABLE TRAINERS (
    trainer_id      VARCHAR2(10)    PRIMARY KEY,
    trainer_name    VARCHAR2(50)    NOT NULL,
    specialization  VARCHAR2(30)    NOT NULL,
    experience_yrs  NUMBER(2)       NOT NULL,
    contact_number  VARCHAR2(15)    UNIQUE NOT NULL,
    CONSTRAINT chk_trainer_spec CHECK (specialization IN ('Cardio','Strength','Yoga','Zumba'))
);

-- ----------------------------------------------------------------
-- Table 3: MEMBERS
-- ----------------------------------------------------------------
CREATE TABLE MEMBERS (
    member_id       VARCHAR2(10)    PRIMARY KEY,
    member_name     VARCHAR2(50)    NOT NULL,
    age             NUMBER(3)       NOT NULL,
    gender          VARCHAR2(10)    NOT NULL,
    contact_number  VARCHAR2(15)    UNIQUE NOT NULL,
    email           VARCHAR2(50)    UNIQUE NOT NULL,
    plan_id         VARCHAR2(10)    REFERENCES PLANS(plan_id),
    trainer_id      VARCHAR2(10)    REFERENCES TRAINERS(trainer_id),
    join_date       DATE            DEFAULT SYSDATE,
    expiry_date     DATE            NOT NULL,
    status          VARCHAR2(10)    DEFAULT 'Active',
    CONSTRAINT chk_member_gender CHECK (gender IN ('Male','Female','Other')),
    CONSTRAINT chk_member_status CHECK (status IN ('Active','Expired','Suspended'))
);

-- ----------------------------------------------------------------
-- Table 4: ATTENDANCE
-- ----------------------------------------------------------------
CREATE TABLE ATTENDANCE (
    attendance_id   VARCHAR2(10)    PRIMARY KEY,
    member_id       VARCHAR2(10)    REFERENCES MEMBERS(member_id),
    check_in        DATE            NOT NULL,
    check_out       DATE,
    CONSTRAINT chk_checkout CHECK (check_out > check_in)
);

-- ----------------------------------------------------------------
-- Table 5: WORKOUTS
-- ----------------------------------------------------------------
CREATE TABLE WORKOUTS (
    workout_id      VARCHAR2(10)    PRIMARY KEY,
    member_id       VARCHAR2(10)    REFERENCES MEMBERS(member_id),
    trainer_id      VARCHAR2(10)    REFERENCES TRAINERS(trainer_id),
    workout_type    VARCHAR2(30)    NOT NULL,
    workout_date    DATE            DEFAULT SYSDATE,
    duration_mins   NUMBER(3)       NOT NULL,
    calories_burnt  NUMBER(5),
    CONSTRAINT chk_workout_type CHECK (workout_type IN ('Cardio','Strength','Yoga','Zumba'))
);

-- ----------------------------------------------------------------
-- Table 6: PAYMENTS
-- ----------------------------------------------------------------
CREATE TABLE PAYMENTS (
    payment_id      VARCHAR2(10)    PRIMARY KEY,
    member_id       VARCHAR2(10)    REFERENCES MEMBERS(member_id),
    plan_id         VARCHAR2(10)    REFERENCES PLANS(plan_id),
    amount_paid     NUMBER(8,2)     NOT NULL,
    payment_date    DATE            DEFAULT SYSDATE,
    payment_mode    VARCHAR2(20)    NOT NULL,
    status          VARCHAR2(10)    DEFAULT 'Success',
    CONSTRAINT chk_pay_mode   CHECK (payment_mode IN ('Cash','UPI','Card')),
    CONSTRAINT chk_pay_status CHECK (status IN ('Success','Failed','Pending'))
);

-- ----------------------------------------------------------------
-- Table 7: EQUIPMENT
-- ----------------------------------------------------------------
CREATE TABLE EQUIPMENT (
    equipment_id    VARCHAR2(10)    PRIMARY KEY,
    equipment_name  VARCHAR2(50)    NOT NULL,
    quantity        NUMBER(3)       NOT NULL,
    condition       VARCHAR2(10)    NOT NULL,
    last_serviced   DATE,
    CONSTRAINT chk_equip_cond CHECK (condition IN ('Good','Fair','Poor'))
);

COMMIT;
