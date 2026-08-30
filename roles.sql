-- ================================================
-- W4 Database Fundamentals - Activity 13
-- SQLite - Roles and Permissions
-- ================================================
-- NOTE: SQLite does not support role-based security, GRANT, or REVOKE.
-- Security in SQLite is primarily at the file system level (file permissions).
-- This file is kept for compatibility with the exercise structure.

-- SQLite limitations:
-- - No CREATE ROLE, GRANT, or REVOKE statements
-- - No row-level security (RLS)
-- - No column-level security
-- - No built-in user authentication
-- - Security is managed through file system permissions on the .db file

-- For production SQLite security:
-- 1. Set appropriate file system permissions on the database file
-- 2. Use SQLCipher for encryption at rest
-- 3. Implement application-level authentication and authorization
-- 4. Use views to simulate row/column-level security (see queries.sql)

-- This file is intentionally left empty as SQLite doesn't support
-- the PostgreSQL role-based security features this exercise teaches.
