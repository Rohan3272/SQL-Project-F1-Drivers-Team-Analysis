Create database F1_Drivers;
use F1_Drivers;
CREATE TABLE f1_drivers (
    Driver VARCHAR(255),
    Nationality VARCHAR(100),
    Seasons TEXT,
    Championships DOUBLE,
    Race_Entries DOUBLE,
    Race_Starts DOUBLE,
    Pole_Positions DOUBLE,
    Race_Wins DOUBLE,
    Podiums DOUBLE,
    Fastest_Laps DOUBLE,
    Points DOUBLE,
    Active VARCHAR(10),
    Championship_Years TEXT,
    Decade INT,
    Pole_Rate DOUBLE,
    Start_Rate DOUBLE,
    Win_Rate DOUBLE,
    Podium_Rate DOUBLE,
    FastLap_Rate DOUBLE,
    Points_Per_Entry DOUBLE,
    Years_Active INT,
    Champion VARCHAR(10)
);

ALTER TABLE F1_Drivers
ADD PRIMARY KEY (Driver);

CREATE TABLE Driver_Teams (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Driver_Name VARCHAR(100),
    Team VARCHAR(100),
    Season INT,
    FOREIGN KEY (Driver_Name)
        REFERENCES F1_Drivers (Driver)
);

INSERT INTO Driver_Teams (Driver_Name, Team, Season) VALUES
('Lewis Hamilton', 'McLaren', 2007),
('Lewis Hamilton', 'McLaren', 2008),
('Lewis Hamilton', 'McLaren', 2009),
('Lewis Hamilton', 'McLaren', 2010),
('Lewis Hamilton', 'McLaren', 2011),
('Lewis Hamilton', 'McLaren', 2012),
('Lewis Hamilton', 'Mercedes', 2013),
('Lewis Hamilton', 'Mercedes', 2014),
('Lewis Hamilton', 'Mercedes', 2015),
('Lewis Hamilton', 'Mercedes', 2016),
('Lewis Hamilton', 'Mercedes', 2017),
('Lewis Hamilton', 'Mercedes', 2018),
('Lewis Hamilton', 'Mercedes', 2019),
('Lewis Hamilton', 'Mercedes', 2020),
('Lewis Hamilton', 'Mercedes', 2021),
('Lewis Hamilton', 'Aston Martin', 2022),
('Michael Schumacher', 'Jordan', 1991),
('Michael Schumacher', 'Benetton', 1992),
('Michael Schumacher', 'Benetton', 1993),
('Michael Schumacher', 'Benetton', 1994),
('Michael Schumacher', 'Benetton', 1995),
('Michael Schumacher', 'Ferrari', 1996),
('Michael Schumacher', 'Ferrari', 1997),
('Michael Schumacher', 'Ferrari', 1998),
('Michael Schumacher', 'Ferrari', 1999),
('Michael Schumacher', 'Ferrari', 2000),
('Michael Schumacher', 'Ferrari', 2001),
('Michael Schumacher', 'Ferrari', 2002),
('Michael Schumacher', 'Ferrari', 2003),
('Michael Schumacher', 'Ferrari', 2004),
('Michael Schumacher', 'Ferrari', 2005),
('Michael Schumacher', 'Ferrari', 2006),
('Michael Schumacher', 'Mercedes', 2010),
('Michael Schumacher', 'Mercedes', 2011),
('Michael Schumacher', 'Mercedes', 2012),
('Sebastian Vettel', 'Toro Rosso', 2007),
('Sebastian Vettel', 'Toro Rosso', 2008),
('Sebastian Vettel', 'Red Bull', 2009),
('Sebastian Vettel', 'Red Bull', 2010),
('Sebastian Vettel', 'Red Bull', 2011),
('Sebastian Vettel', 'Red Bull', 2012),
('Sebastian Vettel', 'Red Bull', 2013),
('Sebastian Vettel', 'Red Bull', 2014),
('Sebastian Vettel', 'Ferrari', 2015),
('Sebastian Vettel', 'Ferrari', 2016),
('Sebastian Vettel', 'Ferrari', 2017),
('Sebastian Vettel', 'Ferrari', 2018),
('Sebastian Vettel', 'Ferrari', 2019),
('Sebastian Vettel', 'Ferrari', 2020),
('Sebastian Vettel', 'Aston Martin', 2021),
('Sebastian Vettel', 'Aston Martin', 2022),
('Max Verstappen', 'Toro Rosso', 2015),
('Max Verstappen', 'Red Bull', 2016),
('Max Verstappen', 'Red Bull', 2017),
('Max Verstappen', 'Red Bull', 2018),
('Max Verstappen', 'Red Bull', 2019),
('Max Verstappen', 'Red Bull', 2020),
('Max Verstappen', 'Red Bull', 2021),
('Max Verstappen', 'Red Bull', 2022),
('Fernando Alonso', 'Minardi', 2001),
('Fernando Alonso', 'Renault', 2003),
('Fernando Alonso', 'Renault', 2004),
('Fernando Alonso', 'Renault', 2005),
('Fernando Alonso', 'Renault', 2006),
('Fernando Alonso', 'McLaren', 2007),
('Fernando Alonso', 'Renault', 2008),
('Fernando Alonso', 'Renault', 2009),
('Fernando Alonso', 'Ferrari', 2010),
('Fernando Alonso', 'Ferrari', 2011),
('Fernando Alonso', 'Ferrari', 2012),
('Fernando Alonso', 'Ferrari', 2013),
('Fernando Alonso', 'Ferrari', 2014),
('Fernando Alonso', 'McLaren', 2015),
('Fernando Alonso', 'McLaren', 2016),
('Fernando Alonso', 'McLaren', 2017),
('Fernando Alonso', 'McLaren', 2018),
('Fernando Alonso', 'Alpine', 2021),
('Fernando Alonso', 'Alpine', 2022),
('Ayrton Senna', 'Toleman', 1984),
('Ayrton Senna', 'Lotus', 1985),
('Ayrton Senna', 'Lotus', 1986),
('Ayrton Senna', 'Lotus', 1987),
('Ayrton Senna', 'McLaren', 1988),
('Ayrton Senna', 'McLaren', 1989),
('Ayrton Senna', 'McLaren', 1990),
('Ayrton Senna', 'McLaren', 1991),
('Ayrton Senna', 'McLaren', 1992),
('Ayrton Senna', 'McLaren', 1993),
('Ayrton Senna', 'Williams', 1994);

# 1. List all the unique F1 teams present in the Driver_Teams table.
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT DISTINCT
    Team AS 'Unique Teams'
FROM
    Driver_Teams;

# 2. Show the Driver Name, Nationality, and Team for the 2010 Season.
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Driver AS Name, Nationality, dt.Team AS Teams
FROM
    F1_Drivers AS fd
        JOIN
    Driver_Teams AS dt ON fd.Driver = dt.Driver_Name
WHERE
    Season = 2010;

# 3. List all years (seasons) that 'Lewis Hamilton' drove for 'Mercedes'.
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Season
FROM
    Driver_Teams
WHERE
    Driver_Name = 'Lewis Hamilton'
        AND Team = 'Mercedes';

# 4. List all drivers who drove for 'Ferrari', ordered by the Season in descending order.
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Driver_Name, Season
FROM
    Driver_Teams
WHERE
    Team = 'Ferrari'
ORDER BY Season DESC;

# 5. Find all teams in the Driver_Teams table that start with the letter 'M'.
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Team
FROM
    Driver_Teams
WHERE
    Team LIKE 'M%';

# 6. How many different seasons has each team competed in according to this dataset? Show the Team and the Count
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Team, COUNT(DISTINCT Season) AS 'Season Count'
FROM
    Driver_Teams
GROUP BY Team;

# 7. Calculate the total career points of all drivers who are currently listed as driving for 'Red Bull' 
-- in the Driver_Teams table.
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    SUM(fd.points) AS 'Career Points'
FROM
    F1_Drivers AS fd
        JOIN
    Driver_Teams AS dt ON fd.Driver = dt.Driver_Name
WHERE
    dt.Team = 'Red Bull';

# 8. List teams that have associated records for less than 3 distinct drivers in this dataset.
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Team, COUNT(DISTINCT Driver_Name)
FROM
    Driver_Teams
GROUP BY Team
HAVING COUNT(DISTINCT Driver_Name) < 3;

# 9. List all drivers from the F1_Drivers table (limit 10) and their team for the year 2021. If they didn't have a team in 2021.
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    fd.Driver, dt.Season, dt.Team
FROM
    F1_Drivers AS fd
        JOIN
    Driver_Teams AS dt ON fd.Driver = dt.Driver_Name
WHERE
    dt.Season = 2021
LIMIT 10;

# 10. Find the Nationality of drivers who have driven for either 'Ferrari' or 'McLaren'.
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    fd.Driver, fd.Nationality, dt.Team
FROM
    F1_Drivers AS fd
        JOIN
    Driver_Teams AS dt ON fd.Driver = dt.Driver_Name
WHERE
    Team = 'Ferrari' OR Team = 'McLaren';

# 11. Which drivers have driven for 'Ferrari' but are NOT of 'Italian' nationality?
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Driver, Nationality
FROM
    F1_Drivers AS fd
        JOIN
    Driver_Teams AS dt ON fd.Driver = dt.Driver_Name
WHERE
    Team = 'Ferrari' IN (SELECT 
            Driver
        FROM
            F1_Drivers
        WHERE
            Nationality != 'Italy');

# 12. Find pairs of drivers who were teammates (drove for the same Team in the same Season). Avoid duplicates (e.g., A-B and B-A).
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT DISTINCT
    A.Driver_Name AS Teammate_1,
    B.Driver_Name AS Teammate_2,
    A.Team,
    A.Season
FROM
    Driver_Teams AS A
        JOIN
    Driver_Teams AS B ON A.Team = B.Team AND A.Season = B.Season
WHERE
    A.Driver_Name > B.Driver_Name;

# 13. Find the team that had the highest number of drivers in a single season.
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Team, Season, Count_Drivers
FROM
    (SELECT 
        Team, Season, COUNT(Driver_Name) AS Count_Drivers
    FROM
        Driver_Teams
    GROUP BY Team , Season) AS Team_Stats
ORDER BY Count_Drivers DESC
LIMIT 1;

# 14. List drivers from F1_Drivers who have NEVER driven for 'Mercedes' (based on the Driver_Teams data).
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT 
    Driver
FROM
    F1_Drivers AS D
WHERE
    NOT EXISTS( SELECT 
            1
        FROM
            Driver_Teams AS T
        WHERE
            T.Driver_Name = D.Driver
                AND T.Team = 'Mercedes');
                
# 15. Create a report showing the Driver Name and a label 'Hybrid Era' if they raced after 2014, otherwise 'V8/V10 Era'.
SELECT 
    *
FROM
    F1_Drivers;
    
SELECT 
    *
FROM
    Driver_Teams;
    
SELECT DISTINCT
    Driver_Name,
    CASE
        WHEN Season >= 2014 THEN 'Hybrid Era'
        ELSE 'V8/V10 Era'
    END AS Era_Label
FROM
    Driver_Teams;








