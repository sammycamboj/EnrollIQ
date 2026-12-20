-- EnrollIQ setup: drops old objects, creates the 11 tables, sequences, triggers and sample data, then creates the 4 views.


BEGIN
    FOR v IN (SELECT view_name FROM user_views
              WHERE view_name IN ('VW_STUDENT_ENROLLMENTS','VW_COURSE_OFFERINGS',
                                  'VW_SECTION_SUMMARY','VW_INSTRUCTOR_SUMMARY')) LOOP
        EXECUTE IMMEDIATE 'DROP VIEW ' || v.view_name;
    END LOOP;
    FOR t IN (SELECT table_name FROM user_tables
              WHERE table_name IN ('WAITLIST','ENROLLMENT','COURSE_SECTION','PREREQUISITE',
                                   'GRADUATE_STUDENT','UNDERGRAD_STUDENT','INSTRUCTOR',
                                   'STUDENT','COURSE','DEPARTMENT','PERSON')) LOOP
        EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS';
    END LOOP;
    FOR q IN (SELECT sequence_name FROM user_sequences
              WHERE sequence_name IN ('SEQ_PERSON','SEQ_ENROLLMENT','SEQ_SECTION','SEQ_WAITLIST')) LOOP
        EXECUTE IMMEDIATE 'DROP SEQUENCE ' || q.sequence_name;
    END LOOP;
END;
/

CREATE TABLE PERSON (
    person_id    VARCHAR2(10)  NOT NULL,
    first_name   VARCHAR2(50)  NOT NULL,
    last_name    VARCHAR2(50)  NOT NULL,
    contact_info VARCHAR2(100),
    CONSTRAINT pk_person PRIMARY KEY (person_id)
);

CREATE TABLE DEPARTMENT (
    department_id   VARCHAR2(10)  NOT NULL,
    department_name VARCHAR2(100) NOT NULL,
    faculty         VARCHAR2(100) NOT NULL,
    CONSTRAINT pk_department PRIMARY KEY (department_id)
);

CREATE TABLE STUDENT (
    student_id      VARCHAR2(10)  NOT NULL,
    student_program VARCHAR2(100) NOT NULL,
    study_year      NUMBER(1) DEFAULT 1 NOT NULL,
    gpa             NUMBER(3,2),
    CONSTRAINT pk_student PRIMARY KEY (student_id),
    CONSTRAINT fk_student_person FOREIGN KEY (student_id)
        REFERENCES PERSON(person_id) ON DELETE CASCADE,
    CONSTRAINT chk_study_year CHECK (study_year BETWEEN 1 AND 7),
    CONSTRAINT chk_gpa CHECK (gpa BETWEEN 0.0 AND 4.33)
);

CREATE TABLE INSTRUCTOR (
    instructor_id VARCHAR2(10) NOT NULL,
    department_id VARCHAR2(10) NOT NULL,
    CONSTRAINT pk_instructor PRIMARY KEY (instructor_id),
    CONSTRAINT fk_instructor_person FOREIGN KEY (instructor_id)
        REFERENCES PERSON(person_id) ON DELETE CASCADE,
    CONSTRAINT fk_instructor_dept FOREIGN KEY (department_id)
        REFERENCES DEPARTMENT(department_id) ON DELETE CASCADE
);

CREATE TABLE UNDERGRAD_STUDENT (
    student_id VARCHAR2(10) NOT NULL,
    co_op      VARCHAR2(3) DEFAULT 'No' NOT NULL,
    CONSTRAINT pk_undergrad PRIMARY KEY (student_id),
    CONSTRAINT fk_undergrad_student FOREIGN KEY (student_id)
        REFERENCES STUDENT(student_id) ON DELETE CASCADE,
    CONSTRAINT chk_coop CHECK (co_op IN ('Yes', 'No'))
);

CREATE TABLE GRADUATE_STUDENT (
    student_id    VARCHAR2(10) NOT NULL,
    thesis_name   VARCHAR2(200),
    supervisor_id VARCHAR2(10),
    CONSTRAINT pk_grad PRIMARY KEY (student_id),
    CONSTRAINT fk_grad_student FOREIGN KEY (student_id)
        REFERENCES STUDENT(student_id) ON DELETE CASCADE,
    CONSTRAINT fk_grad_supervisor FOREIGN KEY (supervisor_id)
        REFERENCES INSTRUCTOR(instructor_id) ON DELETE SET NULL
);

CREATE TABLE COURSE (
    course_code        VARCHAR2(10)  NOT NULL,
    course_name        VARCHAR2(100) NOT NULL,
    course_description VARCHAR2(500),
    credit             NUMBER(3,1) DEFAULT 3.0 NOT NULL,
    department_id      VARCHAR2(10)  NOT NULL,
    CONSTRAINT pk_course PRIMARY KEY (course_code),
    CONSTRAINT fk_course_dept FOREIGN KEY (department_id)
        REFERENCES DEPARTMENT(department_id) ON DELETE CASCADE,
    CONSTRAINT chk_course_credit CHECK (credit > 0)
);

CREATE TABLE PREREQUISITE (
    course_code              VARCHAR2(10) NOT NULL,
    prerequisite_course_code VARCHAR2(10) NOT NULL,
    CONSTRAINT pk_prerequisite PRIMARY KEY (course_code, prerequisite_course_code),
    CONSTRAINT fk_prereq_course FOREIGN KEY (course_code)
        REFERENCES COURSE(course_code) ON DELETE CASCADE,
    CONSTRAINT fk_prereq_required FOREIGN KEY (prerequisite_course_code)
        REFERENCES COURSE(course_code) ON DELETE CASCADE
);

CREATE TABLE COURSE_SECTION (
    section_id       VARCHAR2(10) NOT NULL,
    course_code      VARCHAR2(10) NOT NULL,
    semester         VARCHAR2(20) NOT NULL,
    instructor_id    VARCHAR2(10),
    classroom        VARCHAR2(50),
    meeting_times    VARCHAR2(100),
    section_capacity NUMBER(4) DEFAULT 30 NOT NULL,
    number_enrolled  NUMBER(4) DEFAULT 0 NOT NULL,
    CONSTRAINT pk_course_section PRIMARY KEY (section_id),
    CONSTRAINT fk_section_course FOREIGN KEY (course_code)
        REFERENCES COURSE(course_code) ON DELETE CASCADE,
    CONSTRAINT fk_section_instructor FOREIGN KEY (instructor_id)
        REFERENCES INSTRUCTOR(instructor_id) ON DELETE SET NULL,
    CONSTRAINT chk_capacity CHECK (section_capacity > 0),
    CONSTRAINT chk_enrolled CHECK (number_enrolled >= 0)
);

CREATE TABLE ENROLLMENT (
    enrollment_id   VARCHAR2(10) NOT NULL,
    student_id      VARCHAR2(10) NOT NULL,
    section_id      VARCHAR2(10) NOT NULL,
    status          VARCHAR2(20) DEFAULT 'Enrolled' NOT NULL,
    enrollment_date DATE DEFAULT SYSDATE NOT NULL,
    grade           VARCHAR2(5),
    credit_earned   NUMBER(3,1) DEFAULT 0.0 NOT NULL,
    CONSTRAINT pk_enrollment PRIMARY KEY (enrollment_id),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES STUDENT(student_id) ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_section FOREIGN KEY (section_id)
        REFERENCES COURSE_SECTION(section_id) ON DELETE CASCADE,
    CONSTRAINT chk_enrollment_status CHECK (status IN ('Enrolled', 'Completed', 'Dropped', 'Waitlist'))
);

CREATE TABLE WAITLIST (
    waitlist_id VARCHAR2(10) NOT NULL,
    student_id  VARCHAR2(10) NOT NULL,
    section_id  VARCHAR2(10) NOT NULL,
    date_added  DATE DEFAULT SYSDATE NOT NULL,
    status      VARCHAR2(20) DEFAULT 'Waiting' NOT NULL,
    CONSTRAINT pk_waitlist PRIMARY KEY (waitlist_id),
    CONSTRAINT fk_waitlist_student FOREIGN KEY (student_id)
        REFERENCES STUDENT(student_id) ON DELETE CASCADE,
    CONSTRAINT fk_waitlist_section FOREIGN KEY (section_id)
        REFERENCES COURSE_SECTION(section_id) ON DELETE CASCADE,
    CONSTRAINT chk_waitlist_status CHECK (status IN ('Waiting', 'Expired', 'Cancelled'))
);

-- Sequences and triggers: the APEX forms leave the ID blank and these fill it in
CREATE SEQUENCE seq_person     START WITH 11;
CREATE SEQUENCE seq_enrollment START WITH 12;
CREATE SEQUENCE seq_section    START WITH 7;
CREATE SEQUENCE seq_waitlist   START WITH 4;

CREATE OR REPLACE TRIGGER trg_person_id
BEFORE INSERT ON PERSON FOR EACH ROW
WHEN (NEW.person_id IS NULL)
BEGIN
    :NEW.person_id := 'P' || LPAD(seq_person.NEXTVAL, 3, '0');
END;
/

CREATE OR REPLACE TRIGGER trg_enrollment_id
BEFORE INSERT ON ENROLLMENT FOR EACH ROW
WHEN (NEW.enrollment_id IS NULL)
BEGIN
    :NEW.enrollment_id := 'E' || LPAD(seq_enrollment.NEXTVAL, 3, '0');
END;
/

CREATE OR REPLACE TRIGGER trg_section_id
BEFORE INSERT ON COURSE_SECTION FOR EACH ROW
WHEN (NEW.section_id IS NULL)
BEGIN
    :NEW.section_id := 'SEC' || seq_section.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER trg_waitlist_id
BEFORE INSERT ON WAITLIST FOR EACH ROW
WHEN (NEW.waitlist_id IS NULL)
BEGIN
    :NEW.waitlist_id := 'W' || LPAD(seq_waitlist.NEXTVAL, 3, '0');
END;
/

INSERT INTO PERSON VALUES ('P001', 'Alice', 'Smith', 'alice@test.com');
INSERT INTO PERSON VALUES ('P002', 'Bob', 'Jones', 'bob@test.com');
INSERT INTO PERSON VALUES ('P003', 'Charlie', 'Brown', 'charlie@test.com');
INSERT INTO PERSON VALUES ('P004', 'Diana', 'Prince', 'diana@test.com');
INSERT INTO PERSON VALUES ('P005', 'Evan', 'Lee', 'evan@test.com');
INSERT INTO PERSON VALUES ('P006', 'Fiona', 'Chen', 'fiona@test.com');
INSERT INTO PERSON VALUES ('P007', 'George', 'Patel', 'george@test.com');
INSERT INTO PERSON VALUES ('P008', 'Hannah', 'Kim', 'hannah@test.com');
INSERT INTO PERSON VALUES ('P009', 'Ivan', 'Petrov', 'ivan@test.com');
INSERT INTO PERSON VALUES ('P010', 'Julia', 'Rossi', 'julia@test.com');
INSERT INTO DEPARTMENT VALUES ('CPS', 'Computer Science', 'Faculty of Science');
INSERT INTO DEPARTMENT VALUES ('MTH', 'Mathematics', 'Faculty of Science');
INSERT INTO DEPARTMENT VALUES ('PHY', 'Physics', 'Faculty of Science');
INSERT INTO STUDENT VALUES ('P001', 'Computer Science', 2, 3.75);
INSERT INTO STUDENT VALUES ('P002', 'Mathematics', 1, 3.2);
INSERT INTO STUDENT VALUES ('P005', 'Computer Science', 3, 3.1);
INSERT INTO STUDENT VALUES ('P006', 'Mathematics', 4, 3.9);
INSERT INTO STUDENT VALUES ('P007', 'Physics', 1, 2.8);
INSERT INTO STUDENT VALUES ('P008', 'Computer Science', 1, 3.5);
INSERT INTO INSTRUCTOR VALUES ('P003', 'CPS');
INSERT INTO INSTRUCTOR VALUES ('P004', 'MTH');
INSERT INTO INSTRUCTOR VALUES ('P009', 'CPS');
INSERT INTO INSTRUCTOR VALUES ('P010', 'PHY');
INSERT INTO UNDERGRAD_STUDENT VALUES ('P001', 'Yes');
INSERT INTO UNDERGRAD_STUDENT VALUES ('P005', 'No');
INSERT INTO UNDERGRAD_STUDENT VALUES ('P007', 'Yes');
INSERT INTO UNDERGRAD_STUDENT VALUES ('P008', 'No');
INSERT INTO GRADUATE_STUDENT VALUES ('P002', 'Data Mining Algorithms', 'P003');
INSERT INTO GRADUATE_STUDENT VALUES ('P006', 'Graph Theory Applications', 'P004');
INSERT INTO COURSE VALUES ('CPS510', 'Database Systems', 'Intro to DB systems', 3.0, 'CPS');
INSERT INTO COURSE VALUES ('MTH110', 'Linear Algebra', 'Vectors and matrices', 3.0, 'MTH');
INSERT INTO COURSE VALUES ('CPS209', 'Computer Science II', 'Object-oriented programming', 3.0, 'CPS');
INSERT INTO COURSE VALUES ('CPS305', 'Data Structures', 'Lists, trees and graphs', 3.0, 'CPS');
INSERT INTO COURSE VALUES ('PHY105', 'Mechanics', 'Newtonian mechanics', 3.0, 'PHY');
INSERT INTO COURSE VALUES ('CPS630', 'Web Applications', 'Web development', 3.0, 'CPS');
INSERT INTO PREREQUISITE VALUES ('CPS510', 'MTH110');
INSERT INTO PREREQUISITE VALUES ('CPS510', 'CPS305');
INSERT INTO PREREQUISITE VALUES ('CPS305', 'CPS209');
INSERT INTO COURSE_SECTION VALUES ('SEC1', 'CPS510', 'Fall', 'P003', 'KHE117', 'Mon 10am', 42, 2);
INSERT INTO COURSE_SECTION VALUES ('SEC2', 'MTH110', 'Fall', 'P004', 'ENG103', 'Tue 1pm', 35, 1);
INSERT INTO COURSE_SECTION VALUES ('SEC3', 'CPS209', 'Fall', 'P009', 'KHE125', 'Wed 9am', 40, 1);
INSERT INTO COURSE_SECTION VALUES ('SEC4', 'CPS305', 'Winter', 'P003', 'ENG201', 'Thu 2pm', 35, 1);
INSERT INTO COURSE_SECTION VALUES ('SEC5', 'PHY105', 'Fall', 'P010', 'ENG405', 'Fri 11am', 30, 1);
INSERT INTO COURSE_SECTION VALUES ('SEC6', 'MTH110', 'Winter', 'P004', 'ENG103', 'Mon 3pm', 35, 0);
INSERT INTO ENROLLMENT VALUES ('E001', 'P001', 'SEC1', 'Enrolled', SYSDATE - 0, NULL, 0.0);
INSERT INTO ENROLLMENT VALUES ('E002', 'P002', 'SEC2', 'Enrolled', SYSDATE - 0, NULL, 0.0);
INSERT INTO ENROLLMENT VALUES ('E003', 'P005', 'SEC1', 'Enrolled', SYSDATE - 0, NULL, 0.0);
INSERT INTO ENROLLMENT VALUES ('E004', 'P005', 'SEC3', 'Completed', SYSDATE - 120, 'A', 3.0);
INSERT INTO ENROLLMENT VALUES ('E005', 'P006', 'SEC4', 'Enrolled', SYSDATE - 0, NULL, 0.0);
INSERT INTO ENROLLMENT VALUES ('E006', 'P007', 'SEC5', 'Enrolled', SYSDATE - 0, NULL, 0.0);
INSERT INTO ENROLLMENT VALUES ('E007', 'P008', 'SEC3', 'Enrolled', SYSDATE - 0, NULL, 0.0);
INSERT INTO ENROLLMENT VALUES ('E008', 'P001', 'SEC3', 'Completed', SYSDATE - 120, 'B+', 3.0);
INSERT INTO ENROLLMENT VALUES ('E009', 'P008', 'SEC6', 'Dropped', SYSDATE - 10, NULL, 0.0);
INSERT INTO ENROLLMENT VALUES ('E010', 'P006', 'SEC2', 'Completed', SYSDATE - 120, 'A-', 3.0);
INSERT INTO ENROLLMENT VALUES ('E011', 'P005', 'SEC2', 'Completed', SYSDATE - 120, 'B', 3.0);
INSERT INTO WAITLIST VALUES ('W001', 'P002', 'SEC1', SYSDATE - 0, 'Waiting');
INSERT INTO WAITLIST VALUES ('W002', 'P007', 'SEC1', SYSDATE - 1, 'Waiting');
INSERT INTO WAITLIST VALUES ('W003', 'P008', 'SEC1', SYSDATE - 2, 'Expired');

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

COMMIT;