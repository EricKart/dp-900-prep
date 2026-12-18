-- STEP 6b: The Bunk Calculator (built on top of vw_Attendance)
CREATE OR ALTER VIEW vw_BunkCalculator AS
SELECT
    SubjectName,
    AttendancePct,
    CASE WHEN Attended * 100 >= MinPercent * TotalClasses
         THEN 'SAFE' ELSE 'DANGER' END                              AS Status,
    CASE WHEN Attended * 100 >= MinPercent * TotalClasses
         THEN CAST(FLOOR(Attended * 100.0 / MinPercent) AS INT) - TotalClasses
         ELSE 0 END                                                 AS CanSkip,
    CASE WHEN Attended * 100 < MinPercent * TotalClasses
         THEN CAST(CEILING((MinPercent * TotalClasses - 100.0 * Attended)
                           / (100 - MinPercent)) AS INT)
         ELSE 0 END                                                 AS MustAttend
FROM vw_Attendance;
