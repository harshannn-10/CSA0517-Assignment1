-- CSA0517 | Assignment 1.3 | Meridian Museum | READ-ONLY queries
USE Meridian_Museum;

-- Q1 Open overdue loans
SELECT LoanID, LenderPersonID, DueDate FROM Loan WHERE ReturnDate IS NULL AND DueDate < CURRENT_DATE;

-- Q2 Artifacts without condition reports
SELECT a.ArtifactID, a.AccessionNo, a.Title FROM Artifact a LEFT JOIN Condition_Report c ON c.ArtifactID=a.ArtifactID WHERE c.ReportID IS NULL;

-- Q3 Artifacts included in each loan
SELECT l.LoanID, lo.ArtifactID, lo.ReceivedCondition, lo.LineValue FROM Loan l JOIN Loan_Object lo ON lo.LoanID=l.LoanID ORDER BY l.LoanID,lo.ArtifactID;

-- Q4 Loan history for ArtifactID 1
SELECT l.LoanID,l.StartDate,l.DueDate,l.ReturnDate,l.Status FROM Loan l JOIN Loan_Object lo ON lo.LoanID=l.LoanID WHERE lo.ArtifactID=1 ORDER BY l.StartDate;

-- Q5 Condition evidence for ArtifactID 1
SELECT ReportID,ReportDate,Findings,EvidenceLocation FROM Condition_Report WHERE ArtifactID=1 ORDER BY ReportDate;

-- Q6 Exhibition placement schedule
SELECT p.PlacementID,p.ArtifactID,e.Name AS ExhibitionName,d.SlotNo,d.Gallery,d.Position,p.FromDate,p.ToDate FROM Placement p JOIN Exhibition e ON e.ExhibitionID=p.ExhibitionID JOIN Display_Slot d ON d.ExhibitionID=p.ExhibitionID AND d.SlotNo=p.SlotNo ORDER BY e.StartDate,d.SlotNo;

-- Q7 Loans per lender
SELECT LenderPersonID,COUNT(*) AS LoanCount FROM Loan GROUP BY LenderPersonID ORDER BY LoanCount DESC;

-- Q8 Artifact count and declared value per loan
SELECT LoanID,COUNT(*) AS ArtifactCount,SUM(LineValue) AS TotalDeclaredValue FROM Loan_Object GROUP BY LoanID ORDER BY LoanID;

-- Capture real row counts and elapsed times in Workbench. Warm up, run at least five times, and report median.
