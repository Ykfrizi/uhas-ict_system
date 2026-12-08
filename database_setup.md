# UHAS ICT Inventory database setup

The database is named `uhas_ict_inventory`. These SQL files are kept outside
the application at `C:\Users\YKF\Desktop\uhas_ict`.

## Import with phpMyAdmin

1. Start the XAMPP MySQL/MariaDB service.
2. Open phpMyAdmin and sign in to the local server.
3. Use **Import** and choose `schema.sql` from this folder. The script creates
   the `uhas_ict_inventory` database and its tables without dropping existing
   databases or tables.
4. Import `seed_data.sql` next. It adds generic academic levels and the
   requested equipment categories; it does not invent UHAS schools,
   departments, programmes, courses, users, or equipment.
5. In phpMyAdmin, select `uhas_ict_inventory` and confirm that the tables are
   present.

The scripts use `CREATE ... IF NOT EXISTS` and `INSERT IGNORE` so they can be
re-run without replacing existing rows. They are an initial setup, not an
upgrade mechanism for a changed schema. Put future incremental changes in
`migrations/` and back up the database before applying changes.

## Application connection

Set `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, and `DB_NAME` in
`C:\Users\YKF\Desktop\inventory\.env`. The current local XAMPP server is
MariaDB 10.11.16 on port 3306; the tested local `root` account has no password.
For any shared or deployed environment, create a dedicated database user with
only the permissions the application needs and set its credentials in `.env`.
Never commit `.env` or store plain-text user passwords in the database; user
passwords are stored as hashes by the application.
