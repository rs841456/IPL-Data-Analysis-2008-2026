USE IPL_Data_Analysis;
GO

/*===========================================
 INTERMEDIATE SQL QUERIES
 Project : IPL Data Analysis (2008-2026)
===========================================*/

-- Query 1 : Team-wise Total Wins
SELECT
    winner,
    COUNT(*) AS Total_Wins
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY Total_Wins DESC;
GO

-- Query 2 : Season-wise Matches
SELECT
    season,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY season
ORDER BY season;
GO

-- Query 3 : City-wise Matches
SELECT
    city,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY city
ORDER BY Total_Matches DESC;
GO

-- Query 4 : Venue-wise Matches
SELECT
    venue,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY venue
ORDER BY Total_Matches DESC;
GO

-- Query 5 : Toss Winner Analysis
SELECT
    toss_winner,
    COUNT(*) AS Toss_Wins
FROM ipl_matches
GROUP BY toss_winner
ORDER BY Toss_Wins DESC;
GO

-- Query 6 : Toss Decision Analysis
SELECT
    toss_decision,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY toss_decision;
GO

-- Query 7 : Player of the Match Awards
SELECT
    player_of_match,
    COUNT(*) AS Awards
FROM ipl_matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY Awards DESC;
GO

-- Query 8 : Result Type Analysis
SELECT
    result_type,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY result_type;
GO

-- Query 9 : Match Type Analysis
SELECT
    match_type,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY match_type;
GO

-- Query 10 : Highest Team 1 Score
SELECT TOP 10
    team1,
    team1_runs
FROM ipl_matches
ORDER BY team1_runs DESC;
GO

-- Query 11 : Highest Team 2 Score
SELECT TOP 10
    team2,
    team2_runs
FROM ipl_matches
ORDER BY team2_runs DESC;
GO

-- Query 12 : Biggest Win by Runs
SELECT TOP 10
    winner,
    win_by_runs
FROM ipl_matches
ORDER BY win_by_runs DESC;
GO

-- Query 13 : Biggest Win by Wickets
SELECT TOP 10
    winner,
    win_by_wickets
FROM ipl_matches
ORDER BY win_by_wickets DESC;
GO

-- Query 14 : Matches Played by Each Team
SELECT
    Team,
    COUNT(*) AS Matches_Played
FROM
(
    SELECT team1 AS Team FROM ipl_matches
    UNION ALL
    SELECT team2 FROM ipl_matches
) AS Teams
GROUP BY Team
ORDER BY Matches_Played DESC;
GO

-- Query 15 : Season-wise Winners Count
SELECT
    season,
    winner,
    COUNT(*) AS Wins
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY season, winner
ORDER BY season, Wins DESC;
GO

-- Query 16 : Matches in Each Venue by Season
SELECT
    season,
    venue,
    COUNT(*) AS Matches
FROM ipl_matches
GROUP BY season, venue
ORDER BY season;
GO

-- Query 17 : Cities Hosting IPL
SELECT DISTINCT city
FROM ipl_matches
ORDER BY city;
GO

-- Query 18 : Venues Hosting IPL
SELECT DISTINCT venue
FROM ipl_matches
ORDER BY venue;
GO

-- Query 19 : Total Runs by Team1
SELECT
    team1,
    SUM(team1_runs) AS Total_Runs
FROM ipl_matches
GROUP BY team1
ORDER BY Total_Runs DESC;
GO

-- Query 20 : Total Runs by Team2
SELECT
    team2,
    SUM(team2_runs) AS Total_Runs
FROM ipl_matches
GROUP BY team2
ORDER BY Total_Runs DESC;
GO