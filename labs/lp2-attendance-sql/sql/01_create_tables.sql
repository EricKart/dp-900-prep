-- STEP 4: Create the two tables (safe to run again: it drops old ones first)
DROP TABLE IF EXISTS Classes;
DROP TABLE IF EXISTS Subjects;

CREATE TABLE Subjects (
    SubjectID   INT IDENTITY(1,1) PRIMARY KEY,      -- auto number 1, 2, 3...
    SubjectName NVARCHAR(50) NOT NULL UNIQUE,       -- no two subjects with same name
    Teacher     NVARCHAR(50) NULL,
    MinPercent  INT NOT NULL DEFAULT 75             -- your college's attendance rule
);

CREATE TABLE Classes (
    ClassID   INT IDENTITY(1,1) PRIMARY KEY,
    SubjectID INT NOT NULL FOREIGN KEY REFERENCES Subjects(SubjectID),
    ClassDate DATE NOT NULL,
    Status    CHAR(1) NOT NULL CHECK (Status IN ('P', 'A'))   -- P = Present, A = Absent
);

CREATE INDEX IX_Classes_Subject ON Classes (SubjectID, ClassDate);
