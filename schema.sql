-- Table for the IBM Telco Customer Churn dataset (one row per customer).
-- Works in SQLite; types are simple so it ports easily to PostgreSQL or MySQL.

DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id        TEXT PRIMARY KEY,
    gender             TEXT,
    senior_citizen     INTEGER,      -- 0 = no, 1 = yes
    partner            TEXT,         -- 'Yes' / 'No'
    dependents         TEXT,
    tenure_months      INTEGER,
    phone_service      TEXT,
    internet_service   TEXT,         -- 'DSL' / 'Fiber optic' / 'No'
    contract           TEXT,         -- 'Month-to-month' / 'One year' / 'Two year'
    paperless_billing  TEXT,
    payment_method     TEXT,
    monthly_charges    REAL,
    total_charges      REAL,
    churn              TEXT          -- 'Yes' / 'No'
);
