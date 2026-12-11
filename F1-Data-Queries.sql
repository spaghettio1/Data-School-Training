
// Find the names of all British constructors

SELECT NAME
FROM CONSTRUCTORS
WHERE NATIONALITY = 'British';

// Find details about the 2021 Monaco Grand Prix

SELECT *
FROM TIL_PLAYGROUND.F1.RACES
WHERE NAME LIKE 'Monaco%'
and year = 2021;

// Count the number of British races

SELECT COUNT(NAME)
FROM RACES
WHERE NAME LIKE 'British%';

// Find fastest lap times for all drivers 

SELECT 
    D.DRIVERID
    ,FORENAME || ' ' || SURNAME
    ,R.POSITIONORDER
    ,R.TIME
    ,R.FASTESTLAPTIME
FROM TIL_PLAYGROUND.F1.RESULTS AS R
LEFT JOIN TIL_PLAYGROUND.F1.DRIVERS AS D
    ON R.DRIVERID = D.DRIVERID;

// Count the number of times each DNF reason occurred

SELECT STATUS
    ,COUNT(STATUS)
FROM RESULTS AS R
    INNER JOIN STATUS AS S
    ON R.STATUSID = S.STATUSID
WHERE STATUS != 'Finished'
GROUP BY STATUS;

// Find how many times Lando Norris has won a Grand Prix

SELECT 
    FORENAME || ' ' || SURNAME AS DRIVER
    ,COUNT(RES.RACEID)
FROM RESULTS AS RES
    INNER JOIN DRIVERS AS D
    ON RES.DRIVERID = D.DRIVERID
WHERE DRIVER = 'Lando Norris'
AND RANK = 1
GROUP BY DRIVER;

// Find the most recent Grand Prix in the database, and how many days have passed since the date of the race

SELECT NAME
    ,DATEDIFF(DAY, MAX(DATE), current_date) AS DAYS_SINCE_RACE
FROM RACES
GROUP BY ALL
ORDER BY DAYS_SINCE_RACE ASC
LIMIT 1;

// List each driver's fastest lap speed in the 2021 Monaco Grand Prix, fastest first

SELECT D.FORENAME || ' ' || D.SURNAME AS DRIVER
    ,RA.NAME AS RACE
    ,RA.DATE
    ,RE.FASTESTLAPSPEED
FROM RACES RA
    INNER JOIN RESULTS RE
        ON RA.RACEID = RE.RACEID
    INNER JOIN DRIVERS D
        ON D.DRIVERID = RE.DRIVERID
WHERE NAME LIKE 'Monaco%'
    AND RA.YEAR = 2021
ORDER BY FASTESTLAPSPEED DESC NULLS LAST;

// Find how many times each driver has won a race in the Monaco Grand Prix

SELECT FORENAME || ' ' || SURNAME AS Driver
    ,COUNT(DRIVER)
FROM RACES RA
        INNER JOIN RESULTS RE
            ON RA.RACEID = RE.RACEID
        INNER JOIN DRIVERS D
            ON D.DRIVERID = RE.DRIVERID
WHERE NAME LIKE 'Monaco%'
AND POSITION = 1
GROUP BY DRIVER;


// Find the driver and race with the fastest lap speed of all time in the Monaco Grand Prix

SELECT D.FORENAME || ' ' ||D.SURNAME AS DRIVER
    ,RA.NAME AS RACE
    ,RA.DATE
    ,MAX(RE.FASTESTLAPSPEED) AS "Fastest Speed"
FROM RACES RA
    INNER JOIN RESULTS RE
        ON RA.RACEID = RE.RACEID
    INNER JOIN DRIVERS D
        ON D.DRIVERID = RE.DRIVERID
WHERE NAME = 'Monaco Grand Prix'
GROUP BY RA.NAME, RA.DATE, DRIVER
ORDER BY "Fastest Speed" DESC NULLS LAST
LIMIT 1;

// List of Drivers + Fastest Lap Speed in Monaco in 2021 Compared to the Fastest Lap Speed of All Time (USING A SUBQUERY)
 
SELECT FORENAME || ' ' || SURNAME AS Driver
    ,RA.NAME AS RACE
    ,RA.DATE
    ,RE.FASTESTLAPSPEED
    ,(SELECT 
        MAX(RE.FASTESTLAPSPEED)
    FROM RACES RA
        INNER JOIN RESULTS RE
            ON RA.RACEID = RE.RACEID
    WHERE NAME LIKE 'Monaco%')  AS FASTESTALLTIME
FROM RACES RA
    INNER JOIN RESULTS RE
        ON RA.RACEID = RE.RACEID
    INNER JOIN DRIVERS D
        ON D.DRIVERID = RE.DRIVERID
WHERE NAME LIKE 'Monaco%'
AND RA.YEAR = 2021
ORDER BY FASTESTLAPSPEED DESC NULLS LAST;

// List of Drivers + Fastest Lap Speed in Monaco in 2021 Compared to the Number of Monaco Wins (using a LEFT JOIN on a subquery)

SELECT D.FORENAME || ' ' ||D.SURNAME AS DRIVER
    ,RE.FASTESTLAPSPEED AS "2021 Lap Speeds"
    ,W."Monaco Wins"
FROM RACES RA
    INNER JOIN RESULTS RE
        ON RA.RACEID = RE.RACEID
    INNER JOIN DRIVERS AS D
        ON RE.DRIVERID = D.DRIVERID
    LEFT JOIN (SELECT RE.DRIVERID
                ,COUNT(DISTINCT RE.RACEID) AS "Monaco Wins"
                FROM RESULTS RE
                    INNER JOIN RACES RA
                        ON RA.RACEID = RE.RACEID
                    WHERE RA.NAME = 'Monaco Grand Prix'
                        AND RE.POSITION = 1
                    GROUP BY RE.DRIVERID) AS W 
    ON RE.DRIVERID = W.DRIVERID
WHERE NAME = 'Monaco Grand Prix'
    AND RA.YEAR = 2021
ORDER BY "2021 Lap Speeds" DESC NULLS LAST;
