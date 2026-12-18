-- STEP 10: Try to break the database. Each one SHOULD fail. Run one at a time.

-- Test A: a subject that does not exist (FOREIGN KEY stops it)
INSERT INTO Classes (SubjectID, ClassDate, Status) VALUES (99, '2026-11-23', 'P');

-- Test B: a status that is not P or A (CHECK stops it)
INSERT INTO Classes (SubjectID, ClassDate, Status) VALUES (1, '2026-11-23', 'X');

-- Test C: the same subject twice (UNIQUE stops it)
INSERT INTO Subjects (SubjectName) VALUES ('DBMS');
