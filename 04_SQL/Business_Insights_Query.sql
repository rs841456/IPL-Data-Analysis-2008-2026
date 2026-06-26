USE IPL_Data_Analysis;
GO

/*====================================================
 BUSINESS INSIGHTS
 IPL Data Analysis (2008–2026)
====================================================*/

-- Query 1 : Top 10 Teams by Total Wins
SELECT TOP 10
    winner AS Team,
    COUNT(*) AS Total_Wins
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY Total_Wins DESC;
GO

-- Query 2 : Top 10 Player of the Match Winners
SELECT TOP 10
    player_of_match,
    COUNT(*) AS Awards
FROM ipl_matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY Awards DESC;
GO

-- Query 3 : Best Toss Winning Team
SELECT TOP 10
    toss_winner,
    COUNT(*) AS Toss_Wins
FROM ipl_matches
GROUP BY toss_winner
ORDER BY Toss_Wins DESC;
GO

-- Query 4 : Toss Decision Analysis
SELECT
    toss_decision,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY toss_decision;
GO

-- Query 5 : Venue Hosting Maximum Matches
SELECT TOP 10
    venue,
    COUNT(*) AS Matches
FROM ipl_matches
GROUP BY venue
ORDER BY Matches DESC;
GO

-- Query 6 : City Hosting Maximum Matches
SELECT TOP 10
    city,
    COUNT(*) AS Matches
FROM ipl_matches
GROUP BY city
ORDER BY Matches DESC;
GO

-- Query 7 : Highest Team 1 Score
SELECT TOP 10
    team1,
    team1_runs
FROM ipl_matches
ORDER BY team1_runs DESC;
GO

-- Query 8 : Highest Team 2 Score
SELECT TOP 10
    team2,
    team2_runs
FROM ipl_matches
ORDER BY team2_runs DESC;
GO

-- Query 9 : Biggest Win by Runs
SELECT TOP 10
    winner,
    win_by_runs
FROM ipl_matches
ORDER BY win_by_runs DESC;
GO

-- Query 10 : Biggest Win by Wickets
SELECT TOP 10
    winner,
    win_by_wickets
FROM ipl_matches
ORDER BY win_by_wickets DESC;
GO

-- Query 11 : Most Successful Match Referees
SELECT
    match_referee,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY match_referee
ORDER BY Total_Matches DESC;
GO

-- Query 12 : Most Active Umpire 1
SELECT
    umpire1,
    COUNT(*) AS Matches
FROM ipl_matches
GROUP BY umpire1
ORDER BY Matches DESC;
GO

-- Query 13 : Most Active Umpire 2
SELECT
    umpire2,
    COUNT(*) AS Matches
FROM ipl_matches
GROUP BY umpire2
ORDER BY Matches DESC;
GO

-- Query 14 : Most Common Match Type
SELECT
    match_type,
    COUNT(*) AS Matches
FROM ipl_matches
GROUP BY match_type
ORDER BY Matches DESC;
GO

-- Query 15 : Result Type Analysis
SELECT
    result_type,
    COUNT(*) AS Matches
FROM ipl_matches
GROUP BY result_type
ORDER BY Matches DESC;
GO