USE IPL_Data_Analysis;
GO

-- Query 1: Total Records
SELECT COUNT(*) AS Total_Records
FROM ipl_matches;
GO

-- Query 2: Preview Data
SELECT TOP 10 *
FROM ipl_matches;
GO

-- Query 3: Total Seasons
SELECT COUNT(DISTINCT season) AS Total_Seasons
FROM ipl_matches;
GO

-- Query 4: Total Cities
SELECT COUNT(DISTINCT city) AS Total_Cities
FROM ipl_matches;
GO

-- Query 5: Total Venues
SELECT COUNT(DISTINCT venue) AS Total_Venues
FROM ipl_matches;
GO

-- Query 6: Check NULL Winner
SELECT COUNT(*) AS Winner_Null
FROM ipl_matches
WHERE winner IS NULL;
GO

-- Query 7: Check NULL Player of Match
SELECT COUNT(*) AS Player_Null
FROM ipl_matches
WHERE player_of_match IS NULL;
GO

-- Query 8: Duplicate Records
SELECT
event_name,
season,
match_number,
team1,
team2,
COUNT(*) AS Duplicate_Count
FROM ipl_matches
GROUP BY
event_name,
season,
match_number,
team1,
team2
HAVING COUNT(*)>1;
GO