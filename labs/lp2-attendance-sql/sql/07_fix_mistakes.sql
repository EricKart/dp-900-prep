-- STEP 9: Fix a wrong entry (run one block at a time)

-- See the last 5 entries and note the ClassID you want to fix
SELECT TOP 5 c.ClassID, s.SubjectName, c.ClassDate, c.Status
FROM Classes c JOIN Subjects s ON s.SubjectID = c.SubjectID
ORDER BY c.ClassID DESC;

-- Change Absent to Present (replace 49 with your ClassID)
UPDATE Classes SET Status = 'P' WHERE ClassID = 49;

-- Delete an entry you logged by mistake (replace 49 with your ClassID)
DELETE FROM Classes WHERE ClassID = 49;
