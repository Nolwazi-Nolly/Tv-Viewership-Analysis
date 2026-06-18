--SELECT * FROM [dbo].[BrightTV_UserProfiles cleaned];
--SELECT * FROM [dbo].[BrightTV_Viewership cleaned]

SELECT v.UserID,
       Name,
       Gender,
       Race,
       Age,
       Province,
       Channel2,
       Recorddate,
       Duration2,
       DATENAME(WEEKDAY,recorddate) AS Day,
       DATENAME(MONTH,recorddate) AS Month,
       DATEPART(HOUR,recorddate) Hour_of_day,
   CASE
        WHEN DATEPART(HOUR, recorddate) BETWEEN 0 AND 11 THEN 'Morning'
        WHEN DATEPART(HOUR, recorddate) BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN DATEPART(HOUR, recorddate) BETWEEN 17 AND 23 THEN 'Evening'
        ELSE 'Unknown'
    END AS Time_ucket,
  CASE
    WHEN TRY_CAST(U.Age AS INT) BETWEEN 9 AND 17 THEN 'Teenagers'
    WHEN TRY_CAST(U.Age AS INT) BETWEEN 18 AND 24 THEN 'Young_adults'
    WHEN TRY_CAST(U.Age AS INT) BETWEEN 25 AND 34 THEN 'Adults'
    WHEN TRY_CAST(U.Age AS INT) BETWEEN 35 AND 49 THEN 'Mid_aged_adults'
    WHEN TRY_CAST(U.Age AS INT) BETWEEN 50 AND 65 THEN 'Older_adults'
    WHEN TRY_CAST(U.Age AS INT) > 65 THEN 'Elderly'
    ELSE 'Unknown'
END AS Age_group
FROM [dbo].[BrightTV_Viewership cleaned] AS V
    INNER JOIN [dbo].[BrightTV_UserProfiles cleaned] AS U
    ON V.userid=U.userid 



SELECT 
    Gender,

    SUM(DATEDIFF(SECOND, '00:00:00', Duration2)) AS Total_Seconds,

    SUM(DATEDIFF(SECOND, '00:00:00', Duration2)) / 3600 AS Total_Hours,

    (SUM(DATEDIFF(SECOND, '00:00:00', Duration2)) % 3600) / 60 AS Total_Minutes,

    SUM(DATEDIFF(SECOND, '00:00:00', Duration2)) % 60 AS Total_Seconds_Remaining

FROM [dbo].[BrightTV_Viewership cleaned] AS V
INNER JOIN [dbo].[BrightTV_UserProfiles cleaned] AS U
ON V.userid = U.userid

GROUP BY Gender;


SELECT 
    U.Gender,
    AVG(DATEDIFF(SECOND, '00:00:00', Duration2)) / 60.0 AS Avg_Minutes
FROM [dbo].[BrightTV_Viewership cleaned] V
JOIN [dbo].[BrightTV_UserProfiles cleaned] U
ON V.userid = U.userid
GROUP BY U.Gender;
