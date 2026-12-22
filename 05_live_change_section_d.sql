-- COMP 305 - Team 1 - Fitness Center Database
-- 05_live_change_section_d.sql  Core APP/DB flow & being continuous Section D with ALTER + both INSERTs 
-- adding a new column + named CHECK constraint to Equipment , then running one violating INSERT and one valid INSERT



USE FitnessCenterDB;
GO

-- 1. Add column + CHECK constraint
ALTER TABLE Equipment
ADD WarrantyMonths SMALLINT NULL
    CONSTRAINT CK_Equipment_WarrantyMonths CHECK (WarrantyMonths BETWEEN 0 AND 120);
GO

-- 2. Violating INSERT (expected to fail)
INSERT INTO Equipment (
    EquipmentName, Category, SerialNumber, Location,
    PurchaseDate, PurchasePrice, MaintenanceIntervalDays, Status, WarrantyMonths
)
VALUES (
    N'Demo Row Invalid', 'Cardio', 'SN-DEMO-BAD-01', N'Studio A',
    '2026-12-01', 10000.00, 90, 'Available', 150
);
GO

-- 3. Satisfying INSERT (expected to succeed)
INSERT INTO Equipment (
    EquipmentName, Category, SerialNumber, Location,
    PurchaseDate, PurchasePrice, MaintenanceIntervalDays, Status, WarrantyMonths
)
VALUES (
    N'Demo Row Valid', 'Cardio', 'SN-DEMO-OK-01', N'Studio A',
    '2026-12-01', 10000.00, 90, 'Available', 24
);
GO

-- 4. Confirm the inserted row
SELECT EquipmentID, EquipmentName, SerialNumber, WarrantyMonths
FROM Equipment
WHERE SerialNumber = 'SN-DEMO-OK-01';
GO

