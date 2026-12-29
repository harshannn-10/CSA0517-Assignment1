USE Meridian_Museum;

-- Review ownership history
SELECT ArtifactID, PersonID, OwnershipShare, ValidFrom, ValidTo
FROM Artifact_Owner
ORDER BY ArtifactID, ValidFrom, PersonID;

-- Current ownership rows
SELECT ArtifactID, PersonID, OwnershipShare, ValidFrom
FROM Artifact_Owner
WHERE ValidTo IS NULL
ORDER BY ArtifactID, PersonID;

-- Check current ownership totals. Ideally each fully-owned artifact totals 100%.
SELECT ArtifactID, SUM(OwnershipShare) AS CurrentShareTotal
FROM Artifact_Owner
WHERE ValidTo IS NULL
GROUP BY ArtifactID
ORDER BY ArtifactID;

-- Example historical change for ArtifactID 1.
-- Only run if the old ownership rows are still open and the new rows do not already exist.
-- First inspect rows using the SELECT statements above.
-- UPDATE Artifact_Owner
-- SET ValidTo = '2026-06-30'
-- WHERE ArtifactID = 1 AND ValidTo IS NULL;
--
-- INSERT INTO Artifact_Owner
-- (ArtifactID, PersonID, OwnershipShare, ValidFrom, ValidTo)
-- VALUES
-- (1, 1, 50.00, '2026-07-01', NULL),
-- (1, 2, 50.00, '2026-07-01', NULL);

-- Confirm loan/custody history is unchanged by ownership updates
SELECT l.LoanID, l.LenderPersonID, l.StartDate, l.DueDate, l.ReturnDate,
       lo.ArtifactID, lo.ReceivedCondition
FROM Loan l
JOIN Loan_Object lo ON lo.LoanID = l.LoanID
WHERE lo.ArtifactID = 1
ORDER BY l.StartDate;
