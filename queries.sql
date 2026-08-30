-- ================================================
-- W4 Database Fundamentals - Activity 13
-- SQLite-compatible queries
-- ================================================
-- Note: SQLite has limited security features compared to PostgreSQL
-- These queries focus on audit logging and data analysis

-- ============================================
-- TODO 1: Basic SELECT and UPDATE operations
-- ============================================
-- SQLite doesn't have role-based security, but we can demonstrate basic operations
SELECT * FROM accounts;

-- This UPDATE will work in SQLite (no permission restrictions)
UPDATE accounts SET balance = 10000 WHERE id = 1;
-- Note: In PostgreSQL this would fail with permission denied for sarah_cs

-- ============================================
-- TODO 2: Audit query - access_log from last hour, grouped by username
-- ============================================
SELECT
    username,
    COUNT(DISTINCT table_accessed) AS distinct_tables_touched
FROM access_log
WHERE timestamp >= datetime('now', '-1 hour')
GROUP BY username
ORDER BY username;

-- ============================================
-- TODO 3: SQLite system tables (limited compared to PostgreSQL)
-- ============================================
-- SQLite doesn't have pg_roles, pg_class, pg_namespace
-- Instead, we can query sqlite_master for table information
SELECT
    name AS table_name,
    type AS object_type,
    sql AS definition
FROM sqlite_master
WHERE type IN ('table', 'trigger')
  AND name IN ('customers', 'accounts', 'access_log')
ORDER BY name;

-- Comment on SQLite limitations:
-- SQLite doesn't support role-based security like PostgreSQL.
-- Security in SQLite is primarily at the file system level (file permissions).
-- There are no roles, GRANT/REVOKE statements, row-level security, or column-level security.
-- For this exercise, we focus on schema design and audit logging instead.

-- ============================================
-- TODO 4: Production hardening practices
-- ============================================
/*
The passwords in users.sql are plaintext on purpose for this learning exercise.
A real production bank would do these two things differently:

1. Use strong password hashing (bcrypt, Argon2, or PBKDF2) instead of plaintext storage.
   SQLite doesn't have built-in authentication, so applications must implement
   password hashing at the application level. Plaintext passwords are a critical
   security vulnerability as any database access exposes all credentials.

2. Implement encryption at rest and in transit.
   SQLite databases should be encrypted using SQLCipher or similar encryption
   for production use. Additionally, all connections should use TLS/SSL to prevent
   man-in-the-middle attacks. Unencrypted SQLite files are easily copied if the
   server is compromised.
*/

-- ============================================
-- STRETCH GOALS (SQLite-compatible)
-- ============================================

-- Stretch 1: Simulate row-level security with views
-- Create a view that only shows SG region accounts
CREATE VIEW IF NOT EXISTS sg_accounts AS
SELECT * FROM accounts WHERE region = 'SG';

-- Query the view (simulates customer service seeing only SG accounts)
SELECT * FROM sg_accounts;

-- Stretch 2: Simulate column-level security with views
-- Create a view that excludes the sensitive id_number column
CREATE VIEW IF NOT EXISTS customers_safe AS
SELECT id, name, email, phone, created_at FROM customers;

-- Query the safe view (simulates teller not seeing id_number)
SELECT * FROM customers_safe;

-- Stretch 3: Denial-of-service detection query
-- Flag any user reading > 10 rows in 60 seconds via access_log
SELECT
    username,
    COUNT(*) AS rows_read,
    COUNT(DISTINCT table_accessed) AS tables_touched
FROM access_log
WHERE action = 'SELECT'
  AND timestamp >= datetime('now', '-60 seconds')
GROUP BY username
HAVING COUNT(*) > 10
ORDER BY rows_read DESC;

-- ============================================
-- Additional SQLite-specific queries
-- ============================================

-- View all triggers in the database
SELECT name, sql FROM sqlite_master WHERE type = 'trigger';

-- View all tables in the database
SELECT name, sql FROM sqlite_master WHERE type = 'table';

-- Check foreign key constraints (SQLite requires PRAGMA foreign_keys=ON)
PRAGMA foreign_keys;

-- Enable foreign key constraints (run this at connection start)
PRAGMA foreign_keys = ON;
