USE IPL_Data_Analysis;
GO

/*===========================================
 ADVANCED SQL QUERIES
 Project : IPL Data Analysis (2008-2026)
===========================================*/

-- Query 1 : Top 10 Teams by Wins (RANK)

SELECT
    winner,
    COUNT(*) AS Total_Wins,
    RANK() OVER(ORDER BY COUNT(*) DESC) AS Team_Rank
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY winner;
GO

-- Query 2 : Dense Rank of Players by Awards

SELECT
    player_of_match,
    COUNT(*) AS Awards,
    DENSE_RANK() OVER(ORDER BY COUNT(*) DESC) AS Player_Rank
FROM ipl_matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match;
GO

-- Query 3 : Row Number by Season

SELECT
    season,
    team1,
    team2,
    ROW_NUMBER() OVER(PARTITION BY season ORDER BY [date]) AS Match_No
FROM ipl_matches;
GO

-- Query 4 : Highest Score in Every Season

WITH HighestScore AS
(
SELECT
season,
MAX(team1_runs) AS Highest_Run
FROM ipl_matches
GROUP BY season
)

SELECT *
FROM HighestScore
ORDER BY season;
GO

-- Query 5 : Average Team1 Score

SELECT
team1,
AVG(team1_runs) AS Avg_Score
FROM ipl_matches
GROUP BY team1
ORDER BY Avg_Score DESC;
GO

-- Query 6 : Average Team2 Score

SELECT
team2,
AVG(team2_runs) AS Avg_Score
FROM ipl_matches
GROUP BY team2
ORDER BY Avg_Score DESC;
GO

-- Query 7 : Running Total of Matches

WITH SeasonMatches AS
(
    SELECT
        season,
        COUNT(*) AS Matches
    FROM ipl_matches
    GROUP BY season
)

SELECT
    season,
    Matches,
    SUM(Matches) OVER (
        ORDER BY season
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_Total
FROM SeasonMatches;

-- Query 8 : Previous Season Matches (LAG)

SELECT
season,
COUNT(*) AS Matches,
LAG(COUNT(*),1) OVER(ORDER BY season) AS Previous_Season
FROM ipl_matches
GROUP BY season;
GO

-- Query 9 : Next Season Matches (LEAD)

SELECT
season,
COUNT(*) AS Matches,
LEAD(COUNT(*),1) OVER(ORDER BY season) AS Next_Season
FROM ipl_matches
GROUP BY season;
GO

-- Query 10 : Winning Percentage

SELECT
winner,
COUNT(*) AS Wins,
ROUND(
100.0 * COUNT(*) /
(SELECT COUNT(*) FROM ipl_matches),
2) AS Winning_Percentage
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY Winning_Percentage DESC;
GO

-- Query 11 : Top 5 Highest Team1 Scores

SELECT TOP 5
team1,
team1_runs
FROM ipl_matches
ORDER BY team1_runs DESC;
GO

-- Query 12 : Top 5 Highest Team2 Scores

SELECT TOP 5
team2,
team2_runs
FROM ipl_matches
ORDER BY team2_runs DESC;
GO

-- Query 13 : Top 5 Winning Margins by Runs

SELECT TOP 5
winner,
win_by_runs
FROM ipl_matches
ORDER BY win_by_runs DESC;
GO

-- Query 14 : Top 5 Winning Margins by Wickets

SELECT TOP 5
winner,
win_by_wickets
FROM ipl_matches
ORDER BY win_by_wickets DESC;
GO

-- Query 15 : Team-wise Average Winning Margin

SELECT
winner,
AVG(win_by_runs) AS Avg_Run_Margin
FROM ipl_matches
WHERE win_by_runs > 0
GROUP BY winner
ORDER BY Avg_Run_Margin DESC;
GO

-- Query 16 : Matches Played Every Year

SELECT
season,
COUNT(*) AS Matches
FROM ipl_matches
GROUP BY season
ORDER BY season;
GO

-- Query 17 : Seasons with More Than 70 Matches

SELECT
season,
COUNT(*) AS Matches
FROM ipl_matches
GROUP BY season
HAVING COUNT(*) > 70;
GO

-- Query 18 : Teams Winning More Than 50 Matches

SELECT
winner,
COUNT(*) AS Wins
FROM ipl_matches
GROUP BY winner
HAVING COUNT(*) > 50
ORDER BY Wins DESC;
GO

-- Query 19 : City Hosting Most Matches

SELECT TOP 1
city,
COUNT(*) AS Matches
FROM ipl_matches
GROUP BY city
ORDER BY Matches DESC;
GO

-- Query 20 : Venue Hosting Most Matches

SELECT TOP 1
venue,
COUNT(*) AS Matches
FROM ipl_matches
GROUP BY venue
ORDER BY Matches DESC;
GO