USE IPL_Data_Analysis;
GO

/*====================================================
 STORED PROCEDURES
 Project : IPL Data Analysis (2008–2026)
====================================================*/

-------------------------------------------------------
-- Procedure 1 : Get All Matches of a Season
-------------------------------------------------------
CREATE PROCEDURE sp_GetSeasonMatches
    @Season VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM ipl_matches
    WHERE season = @Season;
END;
GO

-------------------------------------------------------
-- Procedure 2 : Get Matches of a Team
-------------------------------------------------------
CREATE PROCEDURE sp_GetTeamMatches
    @Team VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM ipl_matches
    WHERE team1 = @Team
       OR team2 = @Team;
END;
GO

-------------------------------------------------------
-- Procedure 3 : Get Matches of a City
-------------------------------------------------------
CREATE PROCEDURE sp_GetCityMatches
    @City VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM ipl_matches
    WHERE city = @City;
END;
GO

-------------------------------------------------------
-- Procedure 4 : Get Matches of a Venue
-------------------------------------------------------
CREATE PROCEDURE sp_GetVenueMatches
    @Venue VARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM ipl_matches
    WHERE venue = @Venue;
END;
GO

-------------------------------------------------------
-- Procedure 5 : Get Player of the Match Awards
-------------------------------------------------------
CREATE PROCEDURE sp_GetPlayerAwards
    @Player VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM ipl_matches
    WHERE player_of_match = @Player;
END;
GO

-------------------------------------------------------
-- Procedure 6 : Team Total Wins
-------------------------------------------------------
CREATE PROCEDURE sp_TeamWins
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        winner,
        COUNT(*) AS Total_Wins
    FROM ipl_matches
    WHERE winner IS NOT NULL
    GROUP BY winner
    ORDER BY Total_Wins DESC;
END;
GO

-------------------------------------------------------
-- Procedure 7 : Season Summary
-------------------------------------------------------
CREATE PROCEDURE sp_SeasonSummary
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        season,
        COUNT(*) AS Matches
    FROM ipl_matches
    GROUP BY season
    ORDER BY season;
END;
GO

-------------------------------------------------------
-- Procedure 8 : Venue Summary
-------------------------------------------------------
CREATE PROCEDURE sp_VenueSummary
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        venue,
        COUNT(*) AS Matches
    FROM ipl_matches
    GROUP BY venue
    ORDER BY Matches DESC;
END;
GO




---Testing Procedures

EXEC sp_GetSeasonMatches @Season = '2024';
GO

EXEC sp_GetTeamMatches @Team = 'Chennai Super Kings';
GO

EXEC sp_GetCityMatches @City = 'Mumbai';
GO

EXEC sp_GetVenueMatches @Venue = 'Wankhede Stadium';
GO

EXEC sp_GetPlayerAwards @Player = 'V Kohli';
GO

EXEC sp_TeamWins;
GO

EXEC sp_SeasonSummary;
GO

EXEC sp_VenueSummary;
GO