# Database migrations

`schema.sql` is the initial database baseline. Store future, incremental SQL
changes here using an ordered name such as `002_add_example_column.sql`.
Apply each migration once, in numeric order, and record its application in the
deployment's migration log. Do not edit an already-applied migration; create
another migration for subsequent changes.
