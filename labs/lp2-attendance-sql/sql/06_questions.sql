-- STEP 8: Ask your data questions (run one query at a time)

-- Q1. My full attendance report
SELECT * FROM vw_Attendance;

-- Q2. Can I bunk? (the main daily query)
SELECT * FROM vw_BunkCalculator ORDER BY AttendancePct;

-- Q3. Which subjects are in danger?
SELECT SubjectName, AttendancePct, MustAttend
FROM vw_BunkCalculator
WHERE Status = 'DANGER';

-- Q4. Which day of the week do I miss the most?
SELECT DATENAME(WEEKDAY, ClassDate) AS DayName, COUNT(*) AS ClassesMissed
FROM Classes
WHERE Status = 'A'
GROUP BY DATENAME(WEEKDAY, ClassDate)
ORDER BY ClassesMissed DESC;

-- Q5. Exactly which classes did I miss? (JOIN two tables)
SELECT c.ClassDate, s.SubjectName, s.Teacher
FROM Classes c
JOIN Subjects s ON s.SubjectID = c.SubjectID
WHERE c.Status = 'A'
ORDER BY c.ClassDate;
