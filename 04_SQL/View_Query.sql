USE IPL_Data_Analysis;
GO

/*====================================================
VIEWS
Project : IPL Data Analysis (2008–2026)
====================================================*/

-------------------------------------------------------
-- View 1 : Team Wise Wins
-------------------------------------------------------
CREATE VIEW vw_Team_Wins AS
SELECT
    winner,
    COUNT(*) AS Total_Wins
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY winner;
GO

-------------------------------------------------------
-- View 2 : Season Wise Matches
-------------------------------------------------------
CREATE VIEW vw_Season_Matches AS
SELECT
    season,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY season;
GO

-------------------------------------------------------
-- View 3 : City Wise Matches
-------------------------------------------------------
CREATE VIEW vw_City_Matches AS
SELECT
    city,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY city;
GO

-------------------------------------------------------
-- View 4 : Venue Wise Matches
-------------------------------------------------------
CREATE VIEW vw_Venue_Matches AS
SELECT
    venue,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY venue;
GO

-------------------------------------------------------
-- View 5 : Player of the Match Awards
-------------------------------------------------------
CREATE VIEW vw_Player_Of_Match AS
SELECT
    player_of_match,
    COUNT(*) AS Awards
FROM ipl_matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match;
GO

-------------------------------------------------------
-- View 6 : Toss Decision Summary
-------------------------------------------------------
CREATE VIEW vw_Toss_Decision AS
SELECT
    toss_decision,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY toss_decision;
GO

-------------------------------------------------------
-- View 7 : Match Type Summary
-------------------------------------------------------
CREATE VIEW vw_Match_Type AS
SELECT
    match_type,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY match_type;
GO

-------------------------------------------------------
-- View 8 : Result Type Summary
-------------------------------------------------------
CREATE VIEW vw_Result_Type AS
SELECT
    result_type,
    COUNT(*) AS Total_Matches
FROM ipl_matches
GROUP BY result_type;
GO

-------------------------------------------------------
-- View 9 : Team 1 Performance
-------------------------------------------------------
CREATE VIEW vw_Team1_Performance AS
SELECT
    team1,
    SUM(team1_runs) AS Total_Runs,
    AVG(team1_runs) AS Avg_Runs,
    MAX(team1_runs) AS Highest_Score
FROM ipl_matches
GROUP BY team1;
GO

-------------------------------------------------------
-- View 10 : Team 2 Performance
-------------------------------------------------------
CREATE VIEW vw_Team2_Performance AS
SELECT
    team2,
    SUM(team2_runs) AS Total_Runs,
    AVG(team2_runs) AS Avg_Runs,
    MAX(team2_runs) AS Highest_Score
FROM ipl_matches
GROUP BY team2;
GO






--View Check

SELECT * FROM vw_Team_Wins;
GO

SELECT * FROM vw_Season_Matches;
GO

SELECT * FROM vw_City_Matches;
GO

SELECT * FROM vw_Venue_Matches;
GO

SELECT * FROM vw_Player_Of_Match;
GO