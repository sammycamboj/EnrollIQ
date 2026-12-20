# EnrollIQ

A university course enrollment database, showcased in Oracle APEX. The home page is a dashboard that answers the questions an admin asks every day. How many students are enrolled, which departments are the busiest and which sections are almost full.

![Dashboard](docs/dashboard.png)

## What it does

- Stores students, instructors, courses, sections, enrollments and waitlists in 11 normalized tables.
- Dashboard page with five summary cards, enrollments by department, and seat usage per section.
- Data-entry forms to add and edit people, departments, courses, students, instructors and enrollments.
- Reports for the 25 queries and views listed below.
- Triggers and sequences fill in new IDs, so the forms never ask for one.

## Screenshots

| Department statistics | Add enrollment form |
| --- | --- |
| ![Department statistics](screenshots/apex/departmentstats.png) | ![Enrollment form](screenshots/apex/enrollmentform.png) |

### ER diagram

![ER diagram](docs/diagram.png)

## Tech

Oracle Database, SQL, PL/SQL (triggers and sequences), Oracle APEX, SQL Developer.

## Database design

- 11 tables: `PERSON`, `DEPARTMENT`, `STUDENT`, `INSTRUCTOR`, `UNDERGRAD_STUDENT`, `GRADUATE_STUDENT`, `COURSE`, `PREREQUISITE`, `COURSE_SECTION`, `ENROLLMENT`, `WAITLIST`.
- Students and instructors are specializations of `PERSON`.
- Primary keys, foreign keys with `ON DELETE` rules, and `CHECK` constraints (for example GPA range, study year, enrollment status).
- Every table is in BCNF. I checked this by listing the functional dependencies of each table, and I also ran Bernstein's 3NF synthesis on the full set of dependencies.

## Queries

`queries/` has 25 queries and views, each with a comment saying what question it answers.

- **11 simple queries:** joins, filters, grouping, `HAVING`.
- **4 views:** student enrollments, course offerings, section summary, instructor summary.
- **10 advanced queries:** subqueries, set operations, `NOT EXISTS`, aggregation across several tables.

## How to run it

You need an Oracle APEX workspace

1. Go to SQL Workshop, then **SQL Scripts**, click **Upload**, and choose `sql/setup.sql`. Run it with **Run Now**. This creates the tables, triggers, sequences and views.
2. Upload and run `sql/EnrollIQ_demo_data.sql` the same way. This loads a larger set of fake data (30 students, 14 courses, 23 sections) so the dashboard has something to show.
3. Go to App Builder, then **Import**, choose `apex/EnrollIQ_APEX_export.sql`, and pick **Auto Assign New Application ID**.
4. Run the app.

## Folder layout

```
sql/        setup.sql, EnrollIQ_demo_data.sql
queries/    the 25 queries and views
apex/       APEX application export
docs/       ER diagram, dashboard screenshot
screenshots/apex/   app screenshots
```

## What I learned

- Normalizing first made the later queries much simpler, because each fact lives in one place.
- A `LEFT JOIN` is needed for the department chart. With an inner join, departments with no enrollments disappear from it.
- Keeping `number_enrolled` in sync with the enrollment rows is a real design question. I update it from a count of the enrollment table.

## Author

Samreet (Sammy) Camboj · [LinkedIn](https://www.linkedin.com/in/sammycamboj) · [GitHub](https://github.com/sammycamboj)