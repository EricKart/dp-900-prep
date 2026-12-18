-- STEP 11: Remove the sample data and add YOUR real subjects
DELETE FROM Classes;
DELETE FROM Subjects;

INSERT INTO Subjects (SubjectName, Teacher, MinPercent) VALUES
('Your Subject 1', 'Teacher name', 75),
('Your Subject 2', 'Teacher name', 75),
('Your Subject 3', 'Teacher name', 75);

SELECT * FROM Subjects;
