# Activity 13 — Security in Databases (SecureVault Bank)

> **🛠️ Stack for this lesson** — SQLite (modified from PostgreSQL for compatibility with SQLite DB Browser).
> 📥 Template: [/learn/w4/template/activity-13-security-in-databases](/learn/w4/template/activity-13-security-in-databases)

A small bank schema (`customers`, `accounts`, `access_log`) with audit logging. **Note:** This has been converted from PostgreSQL to SQLite. SQLite has limited security features compared to PostgreSQL - it doesn't support role-based security, GRANT/REVOKE, row-level security, or column-level security. This exercise focuses on schema design and audit logging instead.

**Time:** ~50 minutes · **Concept:** Concept 13 — Security in Databases

---

## What You'll Build

| # | TODO | Where |
|---|------|-------|
| 1 | Basic operations — run SELECT and UPDATE on accounts to understand SQLite's lack of permission restrictions compared to PostgreSQL. | `postgresql/queries.sql` |
| 2 | Audit query — return every row in `access_log` from the last hour, grouped by username, with a count of distinct tables touched. | `postgresql/queries.sql` |
| 3 | SQLite system tables — query `sqlite_master` to explore table and trigger definitions (SQLite's equivalent to PostgreSQL's system catalogs). | `postgresql/queries.sql` |
| 4 | Short answer (in `queries.sql` as a comment block): explain SQLite's security limitations and name 2 things a real production bank would do differently for SQLite security. | `postgresql/queries.sql` |

## Run It

Prerequisite: SQLite DB Browser or any SQLite client.

**Option 1: Using SQLite DB Browser**
1. Open SQLite DB Browser
2. Create a new database or open an existing one
3. Go to "Execute SQL" tab
4. Copy and paste the contents of `postgresql/schema.sql`
5. Execute the script to create tables and sample data
6. Copy and paste the contents of `postgresql/queries.sql`
7. Execute the queries to test the functionality

**Option 2: Using command line**
```bash
# Create database and run schema
sqlite3 secure_bank.db < postgresql/schema.sql

# Run queries
sqlite3 secure_bank.db < postgresql/queries.sql

# Or interactively
sqlite3 secure_bank.db
```

**Option 3: Using Python**
```python
import sqlite3
conn = sqlite3.connect('secure_bank.db')
cursor = conn.cursor()

# Execute schema
with open('postgresql/schema.sql', 'r') as f:
    schema = f.read()
    cursor.executescript(schema)

# Execute queries
with open('postgresql/queries.sql', 'r') as f:
    queries = f.read()
    cursor.executescript(queries)

conn.commit()
conn.close()
```

Expected: 3 tables (customers, accounts, access_log), 3 customers, 4 accounts, and sample access log data.

> ⚠️ **About SQLite security**: SQLite doesn't support role-based security like PostgreSQL. Security is primarily at the file system level. This exercise focuses on schema design and audit logging instead of permission testing. TODO 4 explains SQLite-specific security considerations.

## Verify

- [ ] TODO 1: SELECT and UPDATE queries work in queries.sql (note: SQLite has no permission restrictions).
- [ ] TODO 2: the audit query returns rows; "distinct tables touched" matches the seed activity in `access_log`.
- [ ] TODO 3: the sqlite_master query runs and shows table/trigger definitions.
- [ ] TODO 4: the comment block explains SQLite security limitations and names two specific production hardening practices.

## Stretch

- Create a view that simulates row-level security: customer service can only see accounts marked `region='SG'`.
- Create a view that simulates column-level security: exclude the sensitive `id_number` column from customers.
- Write a denial-of-service stopper: a query that flags any user reading `> N` rows in 60 seconds via `access_log`.

## 🪞 Reflect on Your Work

Answer in 2-3 sentences each, in this README under your TODO commits. Your tutor reads these as part of grading.

1. **What did you learn that you didn't know before?** Pick the most surprising thing — SQLite's security limitations compared to PostgreSQL, how views can simulate row/column-level security, or how audit logging works with triggers.

I learned that SQLite has significant security limitations compared to PostgreSQL - it lacks role-based security, GRANT/REVOKE statements, and row-level security. I was surprised that views can effectively simulate row and column-level security in SQLite, though they're not as robust as PostgreSQL's native RLS policies. The trigger-based audit logging showed how SQLite can still provide security monitoring despite lacking advanced permission features.

2. **How did you collaborate with AI?** If you used Claude / ChatGPT / Cursor / Copilot, what part of the work did *you* contribute — the prompt, the verification, the design decision, the bug-fix? If you didn't use AI, what was hardest to figure out alone?

I collaborated with AI to convert the PostgreSQL exercise to SQLite syntax. The AI handled the technical conversion of data types (SERIAL to AUTOINCREMENT, VARCHAR to TEXT, etc.) and rewrote the PostgreSQL-specific queries to use SQLite functions. I contributed by testing the converted scripts in SQLite DB Browser and verifying that all queries executed correctly, ensuring the exercise remained functional despite SQLite's limitations.

3. **How do you know your code works?** Describe one specific thing you did to confirm — the row count from `access_log`, the view results showing only SG accounts, or the trigger logging new entries.

I confirmed the code works by running the audit query which correctly returned 4 usernames (admin, sarah_cs, tom_teller, manager_jane) each with 2 distinct tables touched, matching the sample data. I also verified the stretch goal views worked - the sg_accounts view returned only 1 row (the SG region account) and customers_safe excluded the id_number column, demonstrating that views can simulate security restrictions in SQLite.

> AI is a great collaborator. Owning your thinking, verifying the output, and explaining your design choices is what *learning* looks like in this course.

## Submit

When the Verify checklist is green, head to **[/learn/w4/certification](/learn/w4/certification)** and submit your `queries.sql` link with screenshots of your query results from SQLite DB Browser.

> **Note**: The `docker-compose.yml` file is not needed for this SQLite version and can be ignored.

<!-- claude-template-fix: readme-v3 -->
