-- EnrollIQ: all 25 queries (11 simple, 4 views, 10 advanced)

-- ===== SIMPLE QUERIES =====

-- PERSON TABLE: get distinct last names of all registered persons sorted alphabetically.
SELECT DISTINCT last_name
FROM PERSON
ORDER BY last_name ASC;

-- DEPARTMENT TABLE: get all departments categorized by faculty.
SELECT faculty, department_name
FROM DEPARTMENT
ORDER BY faculty, department_name;

-- STUDENT TABLE: count the total number of students per study year.
SELECT study_year, COUNT(student_id) AS total_students
FROM STUDENT
GROUP BY study_year
ORDER BY study_year ASC;

-- INSTRUCTOR TABLE: count the total number of instructors assigned to each department.
SELECT department_id, COUNT(instructor_id) AS total_instructors
FROM INSTRUCTOR
GROUP BY department_id;

-- UNDERGRAD_STUDENT TABLE: count the number of undergraduate students by co-op status.
SELECT co_op, COUNT(student_id) AS student_count
FROM UNDERGRAD_STUDENT
GROUP BY co_op;

-- GRADUATE_STUDENT TABLE: get distinct supervisors assigned to graduate students.
SELECT DISTINCT supervisor_id
FROM GRADUATE_STUDENT
WHERE supervisor_id IS NOT NULL;

-- COURSE TABLE: get all courses offered by the computer science department.
SELECT course_code, course_name, credit
FROM COURSE
WHERE department_id = 'CPS'
ORDER BY course_code ASC;

-- PREREQUISITE TABLE: count how many prerequisites each course requires.
SELECT course_code, COUNT(prerequisite_course_code) AS prerequisite_count
FROM PREREQUISITE
GROUP BY course_code;

-- COURSE_SECTION TABLE: find the average section capacity per semester.
SELECT semester, AVG(section_capacity) AS average_capacity
FROM COURSE_SECTION
GROUP BY semester;

-- ENROLLMENT TABLE: count the number of student enrollments grouped by status.
SELECT status, COUNT(enrollment_id) AS total_enrollments
FROM ENROLLMENT
GROUP BY status
ORDER BY total_enrollments DESC;

-- WAITLIST TABLE: get the number of students waitlisted per section.
SELECT section_id, COUNT(student_id) AS waitlist_count
FROM WAITLIST
GROUP BY section_id
ORDER BY waitlist_count DESC;

---------------------------------------------------------------------------

-- VIEW 1: student enrollments 
CREATE OR REPLACE VIEW vw_student_enrollments AS
SELECT
    s.student_id,
    p.first_name || ' ' || p.last_name AS student_name,
    s.student_program,
    e.section_id,
    cs.course_code,
    e.status AS enrollment_status
FROM STUDENT s
JOIN PERSON p          ON s.student_id = p.person_id
JOIN ENROLLMENT e      ON s.student_id = e.student_id
JOIN COURSE_SECTION cs ON e.section_id = cs.section_id;
 
-- VIEW 2: course offering
CREATE OR REPLACE VIEW vw_course_offerings AS
SELECT
    cs.section_id,
    c.course_code,
    c.course_name,
    cs.semester,
    cs.classroom,
    p.first_name || ' ' || p.last_name AS instructor_name
FROM COURSE_SECTION cs
JOIN COURSE c          ON cs.course_code = c.course_code
LEFT JOIN INSTRUCTOR i ON cs.instructor_id = i.instructor_id
LEFT JOIN PERSON p     ON i.instructor_id = p.person_id;
 
-- VIEW 3: section summary 
CREATE OR REPLACE VIEW vw_section_summary AS
SELECT
    cs.section_id,
    c.course_code,
    c.course_name,
    cs.semester,
    p.first_name || ' ' || p.last_name AS instructor_name,
    cs.section_capacity,
    cs.number_enrolled,
    cs.section_capacity - cs.number_enrolled AS available_seats,
    COUNT(w.waitlist_id) AS students_waiting
FROM COURSE_SECTION cs
JOIN COURSE c          ON cs.course_code = c.course_code
LEFT JOIN INSTRUCTOR i ON cs.instructor_id = i.instructor_id
LEFT JOIN PERSON p     ON i.instructor_id = p.person_id
LEFT JOIN WAITLIST w   ON w.section_id = cs.section_id
                      AND w.status = 'Waiting'
GROUP BY
    cs.section_id, c.course_code, c.course_name, cs.semester,
    p.first_name, p.last_name, cs.section_capacity, cs.number_enrolled;
 
-- VIEW 4: instructor summary
CREATE OR REPLACE VIEW vw_instructor_summary AS
SELECT
    i.instructor_id,
    p.first_name || ' ' || p.last_name AS instructor_name,
    d.department_name,
    COUNT(DISTINCT cs.section_id) AS sections_taught,
    COUNT(e.enrollment_id) AS students_enrolled
FROM INSTRUCTOR i
JOIN PERSON p               ON i.instructor_id = p.person_id
JOIN DEPARTMENT d           ON i.department_id = d.department_id
LEFT JOIN COURSE_SECTION cs ON cs.instructor_id = i.instructor_id
LEFT JOIN ENROLLMENT e      ON e.section_id = cs.section_id
                           AND e.status = 'Enrolled'
GROUP BY
    i.instructor_id, p.first_name, p.last_name, d.department_name;
 
-- VIEW RESULTS
SELECT * FROM vw_student_enrollments ORDER BY student_id;
SELECT * FROM vw_course_offerings    ORDER BY section_id;
SELECT * FROM vw_section_summary     ORDER BY section_id;
SELECT * FROM vw_instructor_summary  ORDER BY instructor_id;


-- ===== ADVANCED QUERIES (10) =====

-- ADV 1: Department enrollment statistics (5-table join, GROUP BY, HAVING, COUNT, SUM)
SELECT d.department_name              AS "Department",
       COUNT(DISTINCT cs.section_id)  AS "Sections",
       COUNT(e.enrollment_id)         AS "Enrollments",
       COUNT(DISTINCT s.student_id)   AS "Students",
       SUM(e.credit_earned)           AS "Credits Earned"
FROM DEPARTMENT d
JOIN COURSE c          ON c.department_id = d.department_id
JOIN COURSE_SECTION cs ON cs.course_code = c.course_code
JOIN ENROLLMENT e      ON e.section_id = cs.section_id
JOIN STUDENT s         ON s.student_id = e.student_id
WHERE e.status IN ('Enrolled', 'Completed')
GROUP BY d.department_name
HAVING COUNT(e.enrollment_id) >= 1
ORDER BY "Enrollments" DESC;

-- ADV 2: GPA statistics per program (COUNT, AVG, MIN, MAX, STDDEV)
SELECT student_program                AS "Program",
       COUNT(*)                       AS "Students",
       ROUND(AVG(gpa), 2)             AS "Avg GPA",
       MIN(gpa)                       AS "Min GPA",
       MAX(gpa)                       AS "Max GPA",
       NVL(ROUND(STDDEV(gpa), 2), 0)  AS "Std Dev"
FROM STUDENT
GROUP BY student_program
HAVING COUNT(*) >= 1
ORDER BY "Avg GPA" DESC;

-- ADV 3: Students above their own program's average GPA (correlated subquery)
SELECT p.first_name || ' ' || p.last_name AS "Student",
       s.student_program                  AS "Program",
       s.gpa                              AS "GPA",
       ROUND((SELECT AVG(s2.gpa)
              FROM STUDENT s2
              WHERE s2.student_program = s.student_program), 2) AS "Program Avg"
FROM STUDENT s
JOIN PERSON p ON s.student_id = p.person_id
WHERE s.gpa > (SELECT AVG(s2.gpa)
               FROM STUDENT s2
               WHERE s2.student_program = s.student_program)
ORDER BY s.gpa DESC;

-- ADV 4: Completed courses and credits per student (4-table join, SUM, LISTAGG)
SELECT p.first_name || ' ' || p.last_name  AS "Student",
       COUNT(e.enrollment_id)              AS "Courses Completed",
       SUM(e.credit_earned)                AS "Credits Earned",
       LISTAGG(cs.course_code || ' (' || e.grade || ')', ', ')
           WITHIN GROUP (ORDER BY cs.course_code) AS "Courses (Grade)"
FROM STUDENT s
JOIN PERSON p          ON s.student_id = p.person_id
JOIN ENROLLMENT e      ON e.student_id = s.student_id
JOIN COURSE_SECTION cs ON e.section_id = cs.section_id
WHERE e.status = 'Completed'
GROUP BY s.student_id, p.first_name, p.last_name
ORDER BY "Credits Earned" DESC, "Student";

-- ADV 5: Everyone in the university with their role (UNION)
SELECT p.first_name || ' ' || p.last_name AS "Name",
       'Student'                          AS "Role"
FROM PERSON p
JOIN STUDENT s ON p.person_id = s.student_id
UNION
SELECT p.first_name || ' ' || p.last_name,
       'Instructor'
FROM PERSON p
JOIN INSTRUCTOR i ON p.person_id = i.instructor_id
ORDER BY "Role", "Name";

-- ADV 6: Students both enrolled and on an active waitlist (INTERSECT)
SELECT p.person_id                        AS "ID",
       p.first_name || ' ' || p.last_name AS "Student"
FROM PERSON p
WHERE p.person_id IN (SELECT student_id FROM ENROLLMENT
                      INTERSECT
                      SELECT student_id FROM WAITLIST WHERE status = 'Waiting')
ORDER BY "Student";

-- ADV 7: Courses with no sections scheduled (MINUS)
SELECT course_code AS "Course",
       course_name AS "Course Name"
FROM COURSE
MINUS
SELECT c.course_code,
       c.course_name
FROM COURSE c
JOIN COURSE_SECTION cs ON c.course_code = cs.course_code
ORDER BY 1;

-- ADV 8: Graduate students and their supervisors (6-table join, LEFT JOIN)
SELECT sp.first_name || ' ' || sp.last_name AS "Graduate Student",
       s.student_program                    AS "Program",
       g.thesis_name                        AS "Thesis",
       ip.first_name || ' ' || ip.last_name AS "Supervisor",
       d.department_name                    AS "Supervisor Dept"
FROM GRADUATE_STUDENT g
JOIN STUDENT s          ON g.student_id = s.student_id
JOIN PERSON sp          ON s.student_id = sp.person_id
LEFT JOIN INSTRUCTOR i  ON g.supervisor_id = i.instructor_id
LEFT JOIN PERSON ip     ON i.instructor_id = ip.person_id
LEFT JOIN DEPARTMENT d  ON i.department_id = d.department_id
ORDER BY "Supervisor", "Graduate Student";

-- ADV 9a: Instructors teaching a section that has students waiting (EXISTS)
SELECT p.first_name || ' ' || p.last_name AS "Instructor",
       d.department_name                  AS "Department"
FROM INSTRUCTOR i
JOIN PERSON p     ON i.instructor_id = p.person_id
JOIN DEPARTMENT d ON i.department_id = d.department_id
WHERE EXISTS (SELECT 1
              FROM COURSE_SECTION cs
              JOIN WAITLIST w ON w.section_id = cs.section_id
              WHERE cs.instructor_id = i.instructor_id
                AND w.status = 'Waiting')
ORDER BY "Instructor";

-- ADV 9b: Instructors with NO waitlisted students (NOT EXISTS)
SELECT p.first_name || ' ' || p.last_name AS "Instructor",
       d.department_name                  AS "Department"
FROM INSTRUCTOR i
JOIN PERSON p     ON i.instructor_id = p.person_id
JOIN DEPARTMENT d ON i.department_id = d.department_id
WHERE NOT EXISTS (SELECT 1
                  FROM COURSE_SECTION cs
                  JOIN WAITLIST w ON w.section_id = cs.section_id
                  WHERE cs.instructor_id = i.instructor_id
                    AND w.status = 'Waiting')
ORDER BY "Instructor";