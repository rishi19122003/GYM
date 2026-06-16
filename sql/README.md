# 🏋️ Gym Membership & Workout Tracker

A complete Oracle SQL project that manages gym members, plans, trainers, workouts, attendance, payments, and equipment using real business logic.

---

## 📁 Project Structure

```
GymTracker/
└── sql/
    ├── 01_create_tables.sql   ← DDL: Create all tables
    ├── 02_insert_data.sql     ← DML: Insert sample data
    ├── 03_update_delete.sql   ← DML: Update & Delete operations
    ├── 04_dcl.sql             ← DCL: Grant & Revoke privileges
    ├── 05_tcl.sql             ← TCL: Commit, Rollback, Savepoint
    ├── 06_joins.sql           ← All JOIN queries
    ├── 07_subqueries.sql      ← All Subqueries
    └── 08_aggregations.sql    ← All Aggregation queries
```

---

## 🗄️ Database Schema

### Tables Overview

| Table      | Description                              | Records |
|------------|------------------------------------------|---------|
| PLANS      | Membership plans (Basic/Standard/Premium)| 3       |
| TRAINERS   | Gym trainers with specializations        | 4       |
| MEMBERS    | Gym members linked to plans & trainers   | 10      |
| ATTENDANCE | Member check-in / check-out logs         | 20      |
| WORKOUTS   | Workout sessions per member              | 15      |
| PAYMENTS   | Payment records per member               | 10      |
| EQUIPMENT  | Gym equipment inventory                  | 5       |

### Entity Relationships

```
PLANS ──────────┐
                ├──── MEMBERS ────┬──── ATTENDANCE
TRAINERS ───────┘                 ├──── WORKOUTS
                                  └──── PAYMENTS
```

---

## 🚀 How to Run

> Run files **in order** using Oracle SQL Developer or SQL*Plus.

```sql
@01_create_tables.sql
@02_insert_data.sql
@03_update_delete.sql
@04_dcl.sql
@05_tcl.sql
@06_joins.sql
@07_subqueries.sql
@08_aggregations.sql
```

---

## 📋 File Details

### 01_create_tables.sql — DDL
Creates all 7 tables with full constraints:
- **PRIMARY KEY** on every table
- **FOREIGN KEY** — members → plans, trainers; attendance/workouts/payments → members
- **CHECK** — valid values for gender, status, plan name, specialization, workout type, payment mode
- **UNIQUE** — contact numbers and emails
- **DEFAULT** — join_date and payment_date default to SYSDATE
- Safe re-run: drops existing tables before recreating

### 02_insert_data.sql — DML INSERT
- 3 Plans: Basic (₹999), Standard (₹2499), Premium (₹7999)
- 4 Trainers: Cardio, Strength, Yoga, Zumba specialists
- 10 Members: mix of plans, trainers, active/expired/suspended statuses
- 20 Attendance records across multiple members
- 15 Workout sessions with calories burnt
- 10 Payment records (Cash / UPI / Card)
- 5 Equipment items with condition tracking

### 03_update_delete.sql — DML UPDATE/DELETE
| Operation | Description |
|-----------|-------------|
| UPDATE 1  | Set status = 'Expired' where expiry_date < SYSDATE |
| UPDATE 2  | Downgrade equipment condition: Good → Fair if not serviced in 6+ months |
| UPDATE 3  | Upgrade member MB003 from Basic to Premium plan |
| DELETE 1  | Remove suspended members with no payment history |
| DELETE 2  | Remove failed payment records older than 6 months |

### 04_dcl.sql — DCL
| Role         | Privileges |
|--------------|------------|
| trainer_role | SELECT on MEMBERS; SELECT + INSERT on ATTENDANCE, WORKOUTS |
| admin_role   | ALL PRIVILEGES on PAYMENTS |
| trainer_role | DELETE on MEMBERS is REVOKED |

### 05_tcl.sql — TCL
| Scenario | Description |
|----------|-------------|
| 1 | Successful payment insert → COMMIT |
| 2 | Wrong insert → ROLLBACK |
| 3 | SAVEPOINT before bulk insert → COMMIT or ROLLBACK TO SAVEPOINT |
| 4 | Partial rollback — undo equipment update, keep member update |

### 06_joins.sql — JOINs
| Query | Type | Description |
|-------|------|-------------|
| 1 | INNER JOIN | Active members with plan and trainer name |
| 2 | LEFT JOIN | All members — NULLs show who never visited |
| 3 | SELF JOIN | Members who joined on the same date |
| 4 | 3-Table JOIN | Member + workout type + trainer + calories |
| 5 | FULL OUTER JOIN | All members and all payments including unmatched |

### 07_subqueries.sql — Subqueries
| Query | Description |
|-------|-------------|
| 1 | Members whose plan has expired |
| 2 | Members who paid more than average |
| 3 | Trainer who trained the most members |
| 4 | Active members with no gym visit in last 30 days |
| 5 | Members enrolled in the most expensive plan |

### 08_aggregations.sql — Aggregations
| Query | Description |
|-------|-------------|
| 1 | Total revenue from successful payments |
| 2 | Plan-wise member count (GROUP BY) |
| 3 | Avg calories per workout type (HAVING > 300) |
| 4 | Monthly attendance count |
| 5 | Trainer-wise total workout duration (ORDER BY DESC) |

---

## 🔧 Requirements

- Oracle Database 11g or higher
- Oracle SQL Developer or SQL*Plus
- A user/schema with CREATE TABLE, INSERT, GRANT privileges
- For `04_dcl.sql` — `trainer_role` and `admin_role` must exist (or uncomment the CREATE ROLE lines)

---

## ✅ Concepts Covered

- DDL — CREATE, DROP
- DML — INSERT, UPDATE, DELETE
- DCL — GRANT, REVOKE
- TCL — COMMIT, ROLLBACK, SAVEPOINT
- Joins — INNER, LEFT, SELF, Multi-table, FULL OUTER
- Subqueries — correlated, scalar, IN, NOT IN
- Aggregations — SUM, AVG, COUNT, GROUP BY, HAVING, ORDER BY
- Constraints — PK, FK, CHECK, NOT NULL, UNIQUE, DEFAULT
- Functions — SYSDATE, ADD_MONTHS, TO_CHAR, TRUNC, ROUND, RANK()
