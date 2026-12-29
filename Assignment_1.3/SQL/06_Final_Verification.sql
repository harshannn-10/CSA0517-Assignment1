USE Meridian_Museum;

SHOW TABLES;

SELECT 'Person' AS TableName, COUNT(*) AS RowsCount FROM Person
UNION ALL SELECT 'LenderRole', COUNT(*) FROM LenderRole
UNION ALL SELECT 'Employee', COUNT(*) FROM Employee
UNION ALL SELECT 'Collection_Unit', COUNT(*) FROM Collection_Unit
UNION ALL SELECT 'Collection_Type', COUNT(*) FROM Collection_Type
UNION ALL SELECT 'Artifact', COUNT(*) FROM Artifact
UNION ALL SELECT 'Loan', COUNT(*) FROM Loan
UNION ALL SELECT 'Loan_Object', COUNT(*) FROM Loan_Object
UNION ALL SELECT 'Condition_Report', COUNT(*) FROM Condition_Report
UNION ALL SELECT 'Exhibition', COUNT(*) FROM Exhibition
UNION ALL SELECT 'Display_Slot', COUNT(*) FROM Display_Slot
UNION ALL SELECT 'Placement', COUNT(*) FROM Placement
UNION ALL SELECT 'Person_Phone', COUNT(*) FROM Person_Phone
UNION ALL SELECT 'Artifact_Owner', COUNT(*) FROM Artifact_Owner;

-- Confirm current lender population
SELECT COUNT(*) AS TotalLenders FROM LenderRole;
