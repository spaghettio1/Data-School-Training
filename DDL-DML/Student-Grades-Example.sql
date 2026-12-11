-- Create the required table & call it ‘students_<your_initials>’

CREATE TABLE STUDENTS_MA (
    PERSON VARCHAR
    ,SUBEJECT VARCHAR
    ,SCORE INT
);

SELECT *
FROM STUDENTS_MA;

INSERT INTO STUDENTS_MA VALUES
    ('Pat', 'Math', 90)
    ,('Harriet', 'Math', 80)
    ,('Nathan', 'Math', 70)
    ,('Pat', 'English', 55)
    ,('Harriet', 'English', 75)
    ,('Nathan', 'English', 15)
    ,('Pat', 'Science', 70)
    ,('Harriet', 'Science', 60)
    ,('Nathan', 'Science', 75);

-- Rename the table to ‘exam_results_<your_initials>’

ALTER TABLE STUDENTS_MA RENAME TO EXAM_RESULTS_MA;

SELECT *
FROM EXAM_RESULTS_MA;

-- Add a column called ID & fill this column with IDs 1 (Pat), 2 (Harriet), 3 (Nathan)

ALTER TABLE EXAM_RESULTS_MA
ADD COLUMN ID INT;

UPDATE EXAM_RESULTS_MA
SET ID = CASE WHEN PERSON = 'Pat' THEN 1
              WHEN PERSON = 'Harriet' THEN 2
              WHEN PERSON = 'Nathan' THEN 3
              END;

-- Rename the ‘score’ column to ‘result’

ALTER TABLE EXAM_RESULTS_MA RENAME COLUMN SCORE TO RESULT;

SELECT *
FROM EXAM_RESULTS_MA;

-- Delete all rows from the table with a score less than 50

DELETE
FROM EXAM_RESULTS_MA
WHERE RESULT < 50;

SELECT *
FROM EXAM_RESULTS_MA;

-- Rename the person column to first_name & populate a last_name column

ALTER TABLE EXAM_RESULTS_MA RENAME COLUMN PERSON TO FIRST_NAME;

ALTER TABLE EXAM_RESULTS_MA
ADD COLUMN LAST_NAME VARCHAR;

UPDATE EXAM_RESULTS_MA
SET LAST_NAME = CASE WHEN FIRST_NAME = 'Pat' THEN 'A'
              WHEN FIRST_NAME = 'Harriet' THEN 'B'
              WHEN FIRST_NAME = 'Nathan' THEN 'C'
              END;

SELECT *
FROM EXAM_RESULTS_MA;

-- Create a full_name column by concatinating first_name and last_name

ALTER TABLE EXAM_RESULTS_MA
ADD COLUMN FULL_NAME VARCHAR;

UPDATE EXAM_RESULTS_MA
SET FULL_NAME = FIRST_NAME || ' ' || LAST_NAME;

SELECT *
FROM EXAM_RESULTS_MA;
