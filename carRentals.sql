-- CREATE DATABASE carRentals;

USE carRentals;

-- .....................................................
-- 1. Independent parent tables (no FKs needed)
-- .....................................................


-- DROP TABLE staffs;
-- DROP TABLE customers;
-- DROP TABLE branches;
-- DROP TABLE vehicleCategory;
-- DROP TABLE vehicles;
-- DROP TABLE maintenanceRecord;
-- DROP TABLE rentalRecords;
-- DROP TABLE damageFound;



CREATE TABLE staffs(
    staffID INT PRIMARY KEY,
    staffFullName VARCHAR(40),
    phoneNumber VARCHAR(15),
    email VARCHAR(40),
    staffType ENUM('permanentStaff', 'Temporary staff') NOT NULL,
    staffRole ENUM('BranchManager', 'RentalAgent', 'Mechanic') NOT NULL
);


INSERT INTO staffs
(staffID, staffFullName, phoneNumber, email, staffType, staffRole)
VALUES
(1, 'Bimpe Joy', '07080100701', 'bimpe1@gmail.com', 'permanentStaff', 'BranchManager'),
(2, 'Luchi Kayo', '09034568912', 'luchikayo34@gmail.com', 'Temporary staff', 'Mechanic'),
(3, 'Lekan Uche', '08012345678', 'lekanuche123@gmail.com', 'permanentStaff', 'RentalAgent'),
(4, 'Ahmed Sannusi', '08123456789', 'Ahmedhonest@gmail.com', 'permanentStaff', 'Mechanic'),
(5, 'Emmanuel Laurel', '09034567893', 'emmanuellaurel12@gmail.com', 'Temporary staff', 'RentalAgent');


-- existing and workings
SELECT* FROM staffs;



CREATE TABLE branches (
    branchName ENUM('Yaba', 'Ikeja', 'Lekki', 'Surulere', 'Abuja', 'Ikoyi') PRIMARY KEY NOT NULL,
    branchAddress VARCHAR(40),
    branchPhoneNumber VARCHAR(15)
);

-- existing and working
SELECT * FROM branches;



INSERT INTO branches (branchName, branchAddress, branchPhoneNumber)
VALUES
    ('Yaba', '312 Herbert Macaulay Way, Yaba, Lagos', '08100203675'),
    ('Ikeja', '45 Allen Avenue, Ikeja, Lagos', '08031978585'),
    ('Lekki', '12 Admiralty Way, Lekki, Lagos', '08066169924'),
    ('Surulere', '18 Bode Thomas Street, Surulere, Lagos', '08028122532'),
    ('Abuja', '10 Aminu Kano Crescent, Wuse II, Abuja', '08081234567'),
    ('Ikoyi', '100 Bourdillon Road, Ikoyi, Lagos', '08063719374');


CREATE TABLE vehicleCategory (
    categoryName ENUM('ECONOMY', 'SUV', 'LUXURY', 'VAN') PRIMARY KEY NOT NULL,
    dailyRate DECIMAL(10,2),
    seatingCapacity INT
);


INSERT INTO vehicleCategory (categoryName, dailyRate, seatingCapacity)
VALUES
    ('ECONOMY', 100.00, 4),
    ('SUV', 120.00, 7),
    ('LUXURY', 200.00, 5),
    ('VAN', 250.00, 12);

-- existing and working
SELECT * FROM vehicleCategory;


-- ......................................................
-- 2. Tables that depend on the above
-- ........................................................

CREATE TABLE customers(
    customerID INT PRIMARY KEY AUTO_INCREMENT,
    fullName VARCHAR(40),
    driverLicenseNumber VARCHAR(15),
    phoneNumber VARCHAR(15),
    email VARCHAR(40),
    preferredBranch ENUM('Yaba', 'Ikeja', 'Lekki', 'Surulere', 'Abuja', 'Ikoyi'),
    FOREIGN KEY (preferredBranch) REFERENCES branches(branchName)
);


INSERT INTO customers (fullName, driverLicenseNumber, phoneNumber, email, preferredBranch)
VALUES
    ('Adeyemi Olalekan', 'LNS243526372', '08100203675', 'olalekanabidemi905@gmail.com', 'Yaba'),
    ('Olaomo Victor', 'LNS243386372', '08102854900', 'deyemiolaks@gmail.com', 'Abuja'),
    ('Okikiola Akinboyewa', 'KJA243452632', '08022812084', 'kikiola216@gmail.com', 'Yaba'),
    ('Avahen Wisdom', 'KJA24343876', '08022812084', 'wisdomavahen@gmail.com', 'Yaba');

-- existing and working
SELECT * FROM Customers;

CREATE TABLE vehicles (
    licencePlate VARCHAR(15) PRIMARY KEY,
    categoryName ENUM('ECONOMY', 'SUV', 'LUXURY', 'VAN') NOT NULL,
    baseBranch ENUM('Yaba', 'Ikeja', 'Lekki', 'Surulere', 'Abuja', 'Ikoyi') NOT NULL,
    FOREIGN KEY (categoryName) REFERENCES vehicleCategory(categoryName),
    FOREIGN KEY (baseBranch) REFERENCES branches(branchName)
);


INSERT INTO vehicles (licencePlate, categoryName, baseBranch)
VALUES
		('ABJ-202BB', 'ECONOMY', 'Abuja'),
		('LAG-303CC', 'SUV', 'Ikeja'),
		('LAG-404DD', 'VAN', 'Ikoyi'),
		('LAG-101AA', 'ECONOMY', 'Yaba'),
		('YPK985FH', 'SUV', 'Lekki'),
		('LAG-505EE', 'ECONOMY', 'Ikoyi'),
		('LAG-345BE', 'VAN', 'Surulere');

-- existing and working
SELECT * FROM vehicles;
-- .....................................................
-- 3. Rental records (depends on customers, vehicles, branches)
-- ........................................................

CREATE TABLE rentalRecords (

    rentalID INT PRIMARY KEY AUTO_INCREMENT,
    customerID INT NOT NULL,
    licencePlate VARCHAR(15) NOT NULL,
    pickupDate DATE NOT NULL,
	pickupBranch ENUM('Yaba', 'Ikeja', 'Lekki', 'Surulere', 'Abuja', 'Ikoyi') NOT NULL,
    plannedReturnDate DATE NOT NULL,
    actualReturnDate DATE,
    returnBranch ENUM('Yaba', 'Ikeja', 'Lekki', 'Surulere', 'Abuja', 'Ikoyi'),
    status ENUM('reserved', 'active', 'completed', 'cancelled') NOT NULL DEFAULT 'reserved',
    FOREIGN KEY (customerID) REFERENCES customers(customerID),
    FOREIGN KEY (licencePlate) REFERENCES vehicles(licencePlate),
    FOREIGN KEY (pickupBranch) REFERENCES branches(branchName),
    FOREIGN KEY (returnBranch) REFERENCES branches(branchName)
);

INSERT INTO rentalRecords
(customerID, licencePlate, pickupDate, pickupBranch, plannedReturnDate, actualReturnDate, returnBranch, status)
VALUES
(1, 'LAG-101AA', '2026-07-10', 'Yaba', '2026-07-15', '2026-07-15', 'Yaba', 'completed'),
(2, 'ABJ-202BB', '2026-07-12', 'Abuja', '2026-07-18', NULL, NULL, 'active'),
(3, 'LAG-303CC', '2026-07-14', 'Yaba', '2026-07-20', NULL, NULL, 'reserved'),
(4, 'LAG-404DD', '2026-07-08', 'Lekki', '2026-07-11', '2026-07-11', 'Ikoyi', 'completed'),
(1, 'LAG-505EE', '2026-07-16', 'Ikoyi', '2026-07-22', NULL, NULL, 'active'),
(2, 'LAG-345BE', '2026-08-20', 'Surulere', '2026-12-20', '2026-12-20', 'Surulere', 'completed');




-- existing and working
SELECT * FROM rentalRecords;

-- .......................................................
-- 4. Maintenance records (depends on vehicles, staffs)
-- ..........................................................

CREATE TABLE maintenanceRecord(
    maintenanceID INT PRIMARY KEY AUTO_INCREMENT,
    licencePlate VARCHAR(15) NOT NULL,
    serviceDate DATE,
    maintenanceDiscription VARCHAR(100),
    staff_mechanic INT NOT NULL,
    cost DECIMAL(6,2),
    FOREIGN KEY (licencePlate) REFERENCES vehicles(licencePlate),
    FOREIGN KEY (staff_mechanic) REFERENCES staffs(staffID)
);

INSERT INTO maintenanceRecord
(licencePlate, serviceDate, maintenanceDiscription, staff_mechanic, cost)
VALUES
('LAG-101AA', '2026-07-01', 'Engine oil replacement', 1, 150.00),
('ABJ-202BB', '2026-07-03', 'Brake pad replacement', 2, 350.00),
('LAG-303CC', '2026-07-05', 'Wheel alignment', 1, 100.00),
('LAG-404DD', '2026-07-08', 'Battery replacement', 3, 450.00),
('LAG-505EE', '2026-07-10', 'Air conditioning system repair', 2, 275.00);



INSERT INTO maintenanceRecord
(licencePlate, serviceDate, maintenanceDiscription, staff_mechanic, cost)
VALUES
('LAG-101AA', '2026-07-20', 'Tyre replacement', 2, 180.00);


-- existing and working
SELECT * FROM maintenanceRecord;
-- .........................................................
-- 5. Damage / condition check (depends on rentalRecords)
-- .............................................................

CREATE TABLE damageFound(
    damageID INT PRIMARY KEY AUTO_INCREMENT,
    rentalID INT NOT NULL,
    damageFound VARCHAR(50),
    damageDescription VARCHAR(100),
    additionalCharges DECIMAL(6,2) DEFAULT 0,
    FOREIGN KEY (rentalID) REFERENCES rentalRecords(rentalID)
);

INSERT INTO damageFound
(rentalID, damageFound, damageDescription, additionalCharges)
VALUES
(3, 'Breakage', 'Broken rear mirror', 2000.00),
(4, 'Scratch', 'Windscreen scratched', 4000.00),
(2, 'Failure', 'Brake failure', 3000.00),
(5, 'Noise', 'Fan belt noise', NULL);

-- existing and working
SELECT * FROM damageFound;





-- SELECT * FROM branches;
-- SELECT * FROM customers;
-- SELECT * FROM damageFound;
-- SELECT * FROM maintenanceRecord;
-- SELECT * FROM rentalRecords;
-- SELECT * FROM staffs;
-- SELECT * FROM vehicleCategory;
-- SELECT * FROM vehicles;




-- A

SELECT
    customer.fullName,
    customer.preferredBranch,
    COUNT(rental.rentalID) AS activeRentals
FROM customers customer
LEFT JOIN rentalRecords rental
ON customer.customerID = rental.customerID
AND rental.status = 'active'
GROUP BY
    customer.customerID,
    customer.fullName,
    customer.preferredBranch;


-- B
SELECT 

  category.categoryName,
    SUM(DATEDIFF(rental.actualReturnDate, rental.pickupDate) * category.dailyRate) AS totalRevenue
FROM vehicleCategory category
JOIN vehicles vehicle
ON category.categoryName = vehicle.categoryName
JOIN rentalRecords rental
ON vehicle.licencePlate = rental.licencePlate
WHERE rental.status = 'completed'
GROUP BY category.categoryName
ORDER BY totalRevenue DESC;


-- C

SELECT
    vehicle.licencePlate,
    vehicle.categoryName,
    COUNT(damage.damageID) AS damageIncidents
FROM vehicles vehicle
JOIN rentalRecords rental
ON vehicle.licencePlate = rental.licencePlate
JOIN damageFound damage
ON rental.rentalID = damage.rentalID
GROUP BY
    vehicle.licencePlate,
    vehicle.categoryName
HAVING COUNT(damage.damageID) >= 1
ORDER BY damageIncidents DESC;



-- D

SELECT
    branch.branchName,
    COUNT(vehicle.licencePlate) AS numberOfVehicles
FROM branches branch
LEFT JOIN vehicles vehicle
ON branch.branchName = vehicle.baseBranch
GROUP BY branch.branchName;


-- E
SELECT
    maintenance.licencePlate,
    ROUND(AVG(maintenance.cost), 1) AS averageMaintenanceCost,
    COUNT(*) AS maintenanceCount
FROM maintenanceRecord maintenance
GROUP BY maintenance.licencePlate
HAVING COUNT(*) >= 2;
