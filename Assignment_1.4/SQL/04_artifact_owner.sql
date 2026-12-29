-- CSA0517 | Assignment 1.4 | Shared ownership history
-- Check SHOW TABLES LIKE 'Artifact_Owner' before running.
USE Meridian_Museum;
CREATE TABLE IF NOT EXISTS Artifact_Owner (
 ArtifactID INT NOT NULL, PersonID INT NOT NULL, OwnershipShare DECIMAL(5,2) NOT NULL,
 ValidFrom DATE NOT NULL, ValidTo DATE NULL,
 PRIMARY KEY (ArtifactID,PersonID,ValidFrom),
 FOREIGN KEY (ArtifactID) REFERENCES Artifact(ArtifactID),
 FOREIGN KEY (PersonID) REFERENCES Person(PersonID),
 CHECK (OwnershipShare>0 AND OwnershipShare<=100),
 CHECK (ValidTo IS NULL OR ValidTo>=ValidFrom)
);
SELECT ArtifactID,PersonID,OwnershipShare,ValidFrom,ValidTo FROM Artifact_Owner ORDER BY ArtifactID,ValidFrom,PersonID;
-- Close an old period before inserting a changed share. Do not run example updates blindly.
-- Row-level CHECK cannot ensure that current shares sum to 100%; enforce transactionally.
-- Current implementation supports PERSON owners; ORGANIZATION ownership needs a PARTY supertype.
