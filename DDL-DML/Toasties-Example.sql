-- DDL - Create Table

CREATE TABLE TABLE_1_MA (
    PERSON VARCHAR,
    TOASTIES_CONSUMED INT
);

-- View Table

SELECT *
FROM TABLE_1_MA;

-- DML - Inserting rows into a table

INSERT INTO TABLE_1_MA VALUES
    ('Maria A', 150)
    ,('Melissa O', 8)
    ,('Ken B', 5)
    ,('Hayfaa H', 3)
    ,('Nika P', 11)
    ,('Kainan H', 6);

-- DDL - Creating a table with a select statement

CREATE TABLE TOP_3_MA AS (
SELECT *
FROM TABLE_1_MA
QUALIFY RANK() OVER (ORDER BY TOASTIES_CONSUMED DESC) <=3
);

-- DDL - Renaming a table

ALTER TABLE TOP_3_MA RENAME TO TOP_RANKED_MA;

-- DDL - Renaming a column

ALTER TABLE TOP_RANKED_MA RENAME COLUMN PERSON TO NAME;

-- DDL - Dropping a table

DROP TABLE TOP_RANKED_MA;

-- DDL - Adding a column

ALTER TABLE TABLE_1_MA
ADD COLUMN COHORT INT
DEFAULT 59;

-- View table

SELECT *
FROM TABLE_1_MA;

-- DDL & DML - Adding columns and updating values

ALTER TABLE TABLE_1_MA
ADD COLUMN FIRST_NAME VARCHAR;

UPDATE TABLE_1_MA
SET FIRST_NAME = SPLIT_PART(PERSON, ' ',1);

ALTER TABLE TABLE_1_MA
ADD COLUMN LAST_NAME VARCHAR;

UPDATE TABLE_1_MA
SET LAST_NAME = SPLIT_PART(PERSON, ' ',2);

-- DML - Deleting values

DELETE
FROM TABLE_1_MA
WHERE LENGTH(FIRST_NAME) > 6

-- DML - Truncating table

TRUNCATE TABLE_1_MA;

-- View table

SELECT * 
FROM TABLE_1_MA;

-- DDL - Dropping a table

DROP TABLE TABLE_1_MA;
