USE IPL_Data_Analysis;
GO

/*===========================================
 BASIC SQL QUERIES
 Project : IPL Data Analysis (2008-2026)
===========================================*/

-- Query 1 : Total Matches
SELECT COUNT(*) AS Total_Matches
FROM ipl_matches;
GO

-- Query 2 : Total Seasons
SELECT COUNT(DISTINCT season) AS Total_Seasons
FROM ipl_matches;
GO

-- Query 3 : Total Cities
SELECT COUNT(DISTINCT city) AS Total_Cities
FROM ipl_matches;
GO

-- Query 4 : Total Venues
SELECT COUNT(DISTINCT venue) AS Total_Venues
FROM ipl_matches;
GO

-- Query 5 : Total Match Types
SELECT COUNT(DISTINCT match_type) AS Total_Match_Types
FROM ipl_matches;
GO

-- Query 6 : Total Teams
SELECT COUNT(DISTINCT team_name) AS Total_Teams
FROM
(
    SELECT team1 AS team_name
    FROM ipl_matches

    UNION

    SELECT team2
    FROM ipl_matches
) AS Teams;
GO

-- Query 7 : Total Toss Winning Teams
SELECT COUNT(DISTINCT toss_winner) AS Total_Toss_Winning_Teams
FROM ipl_matches;
GO

-- Query 8 : Total Match Winning Teams
SELECT COUNT(DISTINCT winner) AS Total_Match_Winning_Teams
FROM ipl_matches;
GO

-- Query 9 : Total Player of the Match Winners
SELECT COUNT(DISTINCT player_of_match) AS Total_Player_of_Match
FROM ipl_matches;
GO

-- Query 10 : First Match Date
SELECT MIN([date]) AS First_Match_Date
FROM ipl_matches;
GO

-- Query 11 : Last Match Date
SELECT MAX([date]) AS Last_Match_Date
FROM ipl_matches;
GO

-- Query 12 : Total Match Referees
SELECT COUNT(DISTINCT match_referee) AS Total_Referees
FROM ipl_matches;
GO

-- Query 13 : Total Umpire 1
SELECT COUNT(DISTINCT umpire1) AS Total_Umpire1
FROM ipl_matches;
GO

-- Query 14 : Total Umpire 2
SELECT COUNT(DISTINCT umpire2) AS Total_Umpire2
FROM ipl_matches;
GO

-- Query 15 : Total TV Umpires
SELECT COUNT(DISTINCT tv_umpire) AS Total_TV_Umpires
FROM ipl_matches;
GO

-- Query 16 : Total Reserve Umpires
SELECT COUNT(DISTINCT reserve_umpire) AS Total_Reserve_Umpires
FROM ipl_matches;
GO

-- Query 17 : Total Gender Categories
SELECT COUNT(DISTINCT gender) AS Total_Gender_Categories
FROM ipl_matches;
GO

-- Query 18 : Total Team Types
SELECT COUNT(DISTINCT team_type) AS Total_Team_Types
FROM ipl_matches;
GO

-- Query 19 : Highest Team 1 Score
SELECT MAX(team1_runs) AS Highest_Team1_Score
FROM ipl_matches;
GO

-- Query 20 : Highest Team 2 Score
SELECT MAX(team2_runs) AS Highest_Team2_Score
FROM ipl_matches;
GO