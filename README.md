
## Files
- `er_diagram.png` — final entity-relationship diagram.
- `schema.sql` — creates the database and its six tables.
- `data.sql` — inserts fictional sample records.
- `queries.sql` — implements the 12 required queries, including UPDATE and DELETE.

## How to run
Open MySQL Workbench and execute the files in this order:

1. `schema.sql`
2. `data.sql`
3. `queries.sql`

The schema script creates and selects the `course_registration` database. It drops and recreates the project tables, so rerunning it resets the project data.

