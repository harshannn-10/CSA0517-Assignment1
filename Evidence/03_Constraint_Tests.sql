USE Meridian_Museum;

-- Run EACH test separately. These are intentionally invalid.
-- Capture the actual error shown by your own MySQL Workbench.
-- Do not expect all tests to fail if your current data/schema differs.

-- Test 1: Duplicate accession number (replace with an existing accession number)
-- INSERT INTO Artifact (AccessionNo, Title, Description, CollectionUnitID, CollectionTypeID)
-- VALUES ('ART001', 'Duplicate test', 'Invalid duplicate', 1, 1);

-- Test 2: Invalid lender foreign key
-- INSERT INTO Loan (LenderPersonID, StartDate, DueDate, Status)
-- VALUES (999999999, '2026-01-01', '2026-02-01', 'OPEN');

-- Test 3: Due date earlier than start date
-- INSERT INTO Loan (LenderPersonID, StartDate, DueDate, Status)
-- VALUES (1, '2026-05-10', '2026-05-01', 'OPEN');

-- Test 4: Placement references a display slot that does not exist
-- INSERT INTO Placement (ArtifactID, ExhibitionID, SlotNo, FromDate)
-- VALUES (1, 99999, 99999, '2026-01-01');

-- Test 5: Invalid ownership share
-- INSERT INTO Artifact_Owner (ArtifactID, PersonID, OwnershipShare, ValidFrom)
-- VALUES (1, 1, 120.00, '2026-01-01');

-- Test 6: Invalid ownership period
-- INSERT INTO Artifact_Owner (ArtifactID, PersonID, OwnershipShare, ValidFrom, ValidTo)
-- VALUES (1, 1, 50.00, '2026-06-01', '2026-05-01');
