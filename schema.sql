-- ================================================
-- W4 Database Fundamentals - Activity 13
-- SecureVault Banking Schema (SQLite)
-- ================================================
-- LEARNING GOAL: Practice schema design and audit logging
-- Note: SQLite has limited security features compared to PostgreSQL

DROP TABLE IF EXISTS access_log;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;

-- ============================================
-- Customers
-- ============================================
CREATE TABLE customers (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT NOT NULL,
    email       TEXT UNIQUE NOT NULL,
    phone       TEXT,
    id_number   TEXT,  -- Sensitive field
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- Accounts
-- ============================================
CREATE TABLE accounts (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id     INTEGER REFERENCES customers(id),
    account_number  TEXT UNIQUE NOT NULL,
    balance         REAL DEFAULT 0.00,
    account_type    TEXT   DEFAULT 'checking',
    region          TEXT   DEFAULT 'US',
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- Sample data
-- ============================================
INSERT INTO customers (name, email, phone, id_number) VALUES
    ('John Smith',    'john@email.com',  '555-1234', 'ID-001'),
    ('Alice Johnson', 'alice@email.com', '555-5678', 'ID-002'),
    ('Bob Wilson',    'bob@email.com',   '555-9012', 'ID-003');

INSERT INTO accounts (customer_id, account_number, balance, account_type, region) VALUES
    (1, 'ACC-001-001',  5000.00, 'checking', 'US'),
    (1, 'ACC-001-002', 15000.00, 'savings', 'US'),
    (2, 'ACC-002-001',  3500.00, 'checking', 'SG'),
    (3, 'ACC-003-001',  8000.00, 'checking', 'US');

-- ============================================
-- Audit log
-- ============================================
CREATE TABLE access_log (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    username        TEXT,
    table_accessed  TEXT,
    action          TEXT,
    timestamp       DATETIME DEFAULT CURRENT_TIMESTAMP,
    ip_address      TEXT
);

-- SQLite trigger for logging customer table changes
CREATE TRIGGER customers_access_log_insert
AFTER INSERT ON customers
BEGIN
    INSERT INTO access_log (username, table_accessed, action)
    VALUES ('user', 'customers', 'INSERT');
END;

CREATE TRIGGER customers_access_log_update
AFTER UPDATE ON customers
BEGIN
    INSERT INTO access_log (username, table_accessed, action)
    VALUES ('user', 'customers', 'UPDATE');
END;

CREATE TRIGGER customers_access_log_delete
AFTER DELETE ON customers
BEGIN
    INSERT INTO access_log (username, table_accessed, action)
    VALUES ('user', 'customers', 'DELETE');
END;

-- SQLite trigger for logging accounts table changes
CREATE TRIGGER accounts_access_log_insert
AFTER INSERT ON accounts
BEGIN
    INSERT INTO access_log (username, table_accessed, action)
    VALUES ('user', 'accounts', 'INSERT');
END;

CREATE TRIGGER accounts_access_log_update
AFTER UPDATE ON accounts
BEGIN
    INSERT INTO access_log (username, table_accessed, action)
    VALUES ('user', 'accounts', 'UPDATE');
END;

CREATE TRIGGER accounts_access_log_delete
AFTER DELETE ON accounts
BEGIN
    INSERT INTO access_log (username, table_accessed, action)
    VALUES ('user', 'accounts', 'DELETE');
END;

-- Sample access log data for testing
INSERT INTO access_log (username, table_accessed, action, timestamp) VALUES
    ('admin', 'customers', 'INSERT', datetime('now', '-30 minutes')),
    ('admin', 'accounts', 'INSERT', datetime('now', '-30 minutes')),
    ('admin', 'customers', 'INSERT', datetime('now', '-29 minutes')),
    ('admin', 'accounts', 'INSERT', datetime('now', '-29 minutes')),
    ('admin', 'customers', 'INSERT', datetime('now', '-28 minutes')),
    ('admin', 'accounts', 'INSERT', datetime('now', '-28 minutes')),
    ('admin', 'accounts', 'INSERT', datetime('now', '-27 minutes')),
    ('sarah_cs', 'customers', 'SELECT', datetime('now', '-15 minutes')),
    ('sarah_cs', 'accounts', 'SELECT', datetime('now', '-10 minutes')),
    ('tom_teller', 'customers', 'SELECT', datetime('now', '-5 minutes')),
    ('tom_teller', 'accounts', 'UPDATE', datetime('now', '-3 minutes')),
    ('manager_jane', 'customers', 'UPDATE', datetime('now', '-2 minutes')),
    ('manager_jane', 'accounts', 'UPDATE', datetime('now', '-1 minute'));

-- Verify load
SELECT COUNT(*) AS customers FROM customers;  -- 3
SELECT COUNT(*) AS accounts  FROM accounts;   -- 4
