-- STEP 7: A stored procedure = a saved action. Log a class in one line.
CREATE OR ALTER PROCEDURE LogClass
    @Subject   NVARCHAR(50),
    @Status    CHAR(1),          -- 'P' or 'A'
    @ClassDate DATE = NULL       -- leave empty = today (India time)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Subjects WHERE SubjectName = @Subject)
        THROW 50001, 'Subject not found. Check the spelling with: SELECT * FROM Subjects', 1;

    INSERT INTO Classes (SubjectID, ClassDate, Status)
    SELECT SubjectID,
           COALESCE(@ClassDate, CAST(SYSDATETIMEOFFSET() AT TIME ZONE 'India Standard Time' AS DATE)),
           UPPER(@Status)
    FROM Subjects
    WHERE SubjectName = @Subject;

    -- show the updated result straight away
    SELECT * FROM vw_BunkCalculator WHERE SubjectName = @Subject;
END;
