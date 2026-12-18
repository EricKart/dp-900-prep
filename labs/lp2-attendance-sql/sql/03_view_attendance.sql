-- STEP 6a: A view = a saved query you can use like a table
CREATE OR ALTER VIEW vw_Attendance AS
SELECT
    s.SubjectName,
    COUNT(c.ClassID)                                   AS TotalClasses,
    SUM(CASE WHEN c.Status = 'P' THEN 1 ELSE 0 END)    AS Attended,
    SUM(CASE WHEN c.Status = 'A' THEN 1 ELSE 0 END)    AS Missed,
    CAST(100.0 * SUM(CASE WHEN c.Status = 'P' THEN 1 ELSE 0 END)
         / NULLIF(COUNT(c.ClassID), 0) AS DECIMAL(5,1)) AS AttendancePct,
    s.MinPercent
FROM Subjects s
LEFT JOIN Classes c ON c.SubjectID = s.SubjectID
GROUP BY s.SubjectID, s.SubjectName, s.MinPercent;
