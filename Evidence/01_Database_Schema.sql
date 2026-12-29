-- Meridian Museum DBMS schema
-- MySQL Workbench 8.0.46
-- Run only in a NEW/EMPTY schema. Your current Meridian_Museum database
-- already exists, so do NOT rerun this file over your existing work.

CREATE DATABASE IF NOT EXISTS Meridian_Museum;
USE Meridian_Museum;

CREATE TABLE IF NOT EXISTS Person (
    PersonID BIGINT PRIMARY KEY AUTO_INCREMENT,
    GivenName VARCHAR(60) NOT NULL,
    MiddleName VARCHAR(60),
    FamilyName VARCHAR(60) NOT NULL,
    Email VARCHAR(120) UNIQUE
);

CREATE TABLE IF NOT EXISTS Person_Phone (
    PersonID BIGINT NOT NULL,
    PhoneNo VARCHAR(25) NOT NULL,
    PhoneType VARCHAR(20),
    PRIMARY KEY (PersonID, PhoneNo),
    FOREIGN KEY (PersonID) REFERENCES Person(PersonID)
);

CREATE TABLE IF NOT EXISTS LenderRole (
    PersonID BIGINT PRIMARY KEY,
    LenderSince DATE,
    FOREIGN KEY (PersonID) REFERENCES Person(PersonID)
);

CREATE TABLE IF NOT EXISTS Employee (
    PersonID BIGINT PRIMARY KEY,
    EmployeeNo VARCHAR(30) NOT NULL UNIQUE,
    Role VARCHAR(30) NOT NULL,
    FOREIGN KEY (PersonID) REFERENCES Person(PersonID)
);

CREATE TABLE IF NOT EXISTS Curator (
    PersonID BIGINT PRIMARY KEY,
    Speciality VARCHAR(100),
    FOREIGN KEY (PersonID) REFERENCES Employee(PersonID)
);

CREATE TABLE IF NOT EXISTS Registrar (
    PersonID BIGINT PRIMARY KEY,
    Desk VARCHAR(80),
    FOREIGN KEY (PersonID) REFERENCES Employee(PersonID)
);

CREATE TABLE IF NOT EXISTS Collection_Unit (
    UnitID INT PRIMARY KEY AUTO_INCREMENT,
    UnitName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Collection_Type (
    TypeID INT PRIMARY KEY AUTO_INCREMENT,
    TypeName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Artifact (
    ArtifactID BIGINT PRIMARY KEY AUTO_INCREMENT,
    AccessionNo VARCHAR(30) NOT NULL UNIQUE,
    Title VARCHAR(150) NOT NULL,
    Description TEXT,
    CollectionUnitID INT NOT NULL,
    CollectionTypeID INT NOT NULL,
    FOREIGN KEY (CollectionUnitID) REFERENCES Collection_Unit(UnitID),
    FOREIGN KEY (CollectionTypeID) REFERENCES Collection_Type(TypeID)
);

CREATE TABLE IF NOT EXISTS Loan (
    LoanID BIGINT PRIMARY KEY AUTO_INCREMENT,
    LenderPersonID BIGINT NOT NULL,
    StartDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    Status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_loan_dates CHECK (DueDate >= StartDate),
    CONSTRAINT chk_return_date CHECK (ReturnDate IS NULL OR ReturnDate >= StartDate),
    FOREIGN KEY (LenderPersonID) REFERENCES LenderRole(PersonID)
);

CREATE TABLE IF NOT EXISTS Loan_Object (
    LoanID BIGINT NOT NULL,
    ArtifactID BIGINT NOT NULL,
    ReceivedCondition VARCHAR(500),
    LineValue DECIMAL(12,2),
    PRIMARY KEY (LoanID, ArtifactID),
    FOREIGN KEY (LoanID) REFERENCES Loan(LoanID),
    FOREIGN KEY (ArtifactID) REFERENCES Artifact(ArtifactID)
);

CREATE TABLE IF NOT EXISTS Condition_Report (
    ReportID BIGINT PRIMARY KEY AUTO_INCREMENT,
    ArtifactID BIGINT NOT NULL,
    LoanID BIGINT NULL,
    ReportDate DATE NOT NULL,
    Findings TEXT NOT NULL,
    EvidenceLocation VARCHAR(255),
    FOREIGN KEY (ArtifactID) REFERENCES Artifact(ArtifactID),
    FOREIGN KEY (LoanID, ArtifactID) REFERENCES Loan_Object(LoanID, ArtifactID)
);

CREATE TABLE IF NOT EXISTS Exhibition (
    ExhibitionID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(120) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    CONSTRAINT chk_exhibition_dates CHECK (EndDate >= StartDate)
);

CREATE TABLE IF NOT EXISTS Display_Slot (
    ExhibitionID INT NOT NULL,
    SlotNo INT NOT NULL,
    Gallery VARCHAR(80),
    Position VARCHAR(80),
    PRIMARY KEY (ExhibitionID, SlotNo),
    FOREIGN KEY (ExhibitionID) REFERENCES Exhibition(ExhibitionID)
);

CREATE TABLE IF NOT EXISTS Placement (
    PlacementID BIGINT PRIMARY KEY AUTO_INCREMENT,
    ArtifactID BIGINT NOT NULL,
    ExhibitionID INT NOT NULL,
    SlotNo INT NOT NULL,
    FromDate DATE NOT NULL,
    ToDate DATE NULL,
    CONSTRAINT chk_placement_dates CHECK (ToDate IS NULL OR ToDate >= FromDate),
    FOREIGN KEY (ArtifactID) REFERENCES Artifact(ArtifactID),
    FOREIGN KEY (ExhibitionID, SlotNo)
        REFERENCES Display_Slot(ExhibitionID, SlotNo)
);

-- Assignment 1.4: historical/shared legal ownership.
CREATE TABLE IF NOT EXISTS Artifact_Owner (
    ArtifactID BIGINT NOT NULL,
    PersonID BIGINT NOT NULL,
    OwnershipShare DECIMAL(5,2) NOT NULL,
    ValidFrom DATE NOT NULL,
    ValidTo DATE NULL,
    PRIMARY KEY (ArtifactID, PersonID, ValidFrom),
    CONSTRAINT chk_owner_share CHECK (OwnershipShare > 0 AND OwnershipShare <= 100),
    CONSTRAINT chk_owner_dates CHECK (ValidTo IS NULL OR ValidTo >= ValidFrom),
    FOREIGN KEY (ArtifactID) REFERENCES Artifact(ArtifactID),
    FOREIGN KEY (PersonID) REFERENCES Person(PersonID)
);
