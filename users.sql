-- ================================================
-- W4 Database Fundamentals - Activity 13
-- SQLite - User Management
-- ================================================
-- NOTE: SQLite does not support CREATE USER or user authentication.
-- This file is kept for compatibility with the exercise structure.

-- SQLite limitations:
-- - No CREATE USER or DROP USER statements
-- - No built-in authentication system
-- - No password management at the database level
-- - All connections have full access to the database file
-- - User management must be implemented at the application level

-- For production SQLite user management:
-- 1. Implement application-level authentication (e.g., OAuth, JWT)
-- 2. Use middleware to enforce permissions before database queries
-- 3. Consider using a connection pooler with authentication
-- 4. Encrypt sensitive data at the application level before storage

-- The sample access log data has been moved to schema.sql
-- since SQLite doesn't have separate user management.

-- This file is intentionally left empty as SQLite doesn't support
-- the PostgreSQL user management features this exercise teaches.
