 CREATE DATABASE NationalLogestics;
 USE NationalLogestics;

CREATE TABLE Supplier (
    SupplierID INT PRIMARY KEY AUTO_INCREMENT,
    SupplierName VARCHAR(100),
    Location VARCHAR(100),
    PhoneNumber int
);


CREATE TABLE Receiver (
    ReceiverID INT PRIMARY KEY AUTO_INCREMENT,
    SupplierID INT,
    ReceiverName VARCHAR(100),
    ReceiverLocation VARCHAR(100),
    PhoneNumber int,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
);

CREATE TABLE Manager (
    ManagerID INT PRIMARY KEY AUTO_INCREMENT,
    ManagerName VARCHAR(100),
    Address VARCHAR(255),
    PhoneNumber int
);

CREATE TABLE Warehouse (
    WarehouseID INT PRIMARY KEY AUTO_INCREMENT,
    Capacity INT,
    Location VARCHAR(100),
    ManagerID INT,
    FOREIGN KEY (ManagerID) REFERENCES Manager(ManagerID)
);

CREATE TABLE Vehicle (
    VehicleID INT PRIMARY KEY AUTO_INCREMENT,
    PlateNumber VARCHAR(20),
    VehicleType VARCHAR(50),
    VehicleStatus VARCHAR(50),
    Capacity INT,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
);

CREATE TABLE Driver (
    DriverID INT PRIMARY KEY AUTO_INCREMENT,
    PhoneNumber VARCHAR(20),
    LicenseNumber VARCHAR(50),
    AssignedDate DATE,
    DriverStatus VARCHAR(50),
    SupplierID INT,
    VehicleID INT,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID)
);

CREATE TABLE Route (
    RouteID INT PRIMARY KEY AUTO_INCREMENT,
    StartLocation VARCHAR(100),
    FinalLocation VARCHAR(100),
    DistanceInKM INT,
    EstimatedTime INT
);

CREATE TABLE Package (
    PackageID INT PRIMARY KEY AUTO_INCREMENT,
    SupplierID INT,
    ReceiverID INT,
    Weight DECIMAL(10,2),
    DeliveryLocation VARCHAR(100),
    PackageStatus VARCHAR(50),
    Price DECIMAL(10,2),
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
    FOREIGN KEY (ReceiverID) REFERENCES Receiver(ReceiverID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    ReceiverID INT,
    OrderDate DATE,
    FOREIGN KEY (ReceiverID) REFERENCES Receiver(ReceiverID)
);

CREATE TABLE OrderPackage (
    OrderID INT ,
    PackageID INT,
    Quantity INT,
    PRIMARY KEY (OrderID, PackageID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (PackageID) REFERENCES Package(PackageID)
);

CREATE TABLE Shipment (
    ShipmentID INT PRIMARY KEY AUTO_INCREMENT,
    DriverID INT,
    VehicleID INT,
    PackageID INT,
    DepartureTime DATETIME,
    DeliveryDate DATE,
    TransportDate DATE,
    TransportStatus VARCHAR(50),
    FOREIGN KEY (DriverID) REFERENCES Driver(DriverID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID),
    FOREIGN KEY (PackageID) REFERENCES Package(PackageID)
);

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    PaymentMethod VARCHAR(50),
    Price DECIMAL(10, 2),
    PaymentStatus VARCHAR(50),
    PaymentDate DATE,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);


CREATE TABLE SuppliersName (
	SupplierId INT PRIMARY KEY AUTO_INCREMENT,
    SupplierName VARCHAR(255)
);


INSERT INTO Supplier (SupplierName, Location, PhoneNumber) VALUES
('Ethiopian Coffee Collective', 'Addis Ababa', 911234567),
('Sheba Handicrafts', 'Gondar', 922345678),
('Simien Spice Traders', 'Bahir Dar', 933456789),
('Lucy Honey Producers', 'Hawassa', 944567890),
('Habesha Textile Works', 'Harar', 955678901),
('Tigray Pottery Makers', 'Mekele', 966789012),
('Omo Valley Artisans', 'Jinka', 977890123),
('Rastafari Cultural Shop', 'Shashemene', 988901234),
('Lalibela Stone Crafters', 'Lalibela', 999012345),
('Dallo Farmers Union', 'Dire Dawa', 910123456);

INSERT INTO Receiver (SupplierID, ReceiverName, ReceiverLocation, PhoneNumber) VALUES
(1, 'Addis Merkato Coffee Shops', 'Addis Ababa', 911987654),
(2, 'Fasil Ghebbi Cultural Store', 'Gondar', 922876543),
(3, 'Bahir Dar Spice Market', 'Bahir Dar', 933765432),
(4, 'Hawassa Honey Hub', 'Hawassa', 944654321),
(5, 'Harar Cultural Clothing Center', 'Harar', 955543210),
(6, 'Mekele Traditional Pottery', 'Mekele', 966432109),
(7, 'Jinka Tribal Art Market', 'Jinka', 977321098),
(8, 'Shashemene Rastafari Market', 'Shashemene', 988210987),
(9, 'Lalibela Religious Artifacts', 'Lalibela', 999109876),
(10, 'Dire Dawa Grain Wholesalers', 'Dire Dawa', 910098765);

INSERT INTO Manager (ManagerName, Address, PhoneNumber) VALUES
('Alemu Kebede', 'Bole Road, Addis Ababa', 911112233),
('Tigist Bekele', 'Gondar Castle Area', 922223344),
('Mekdes Assefa', 'Lake Tana Street, Bahir Dar', 933334455),
('Ephrem Solomon', 'Hawassa Lake View', 944445566),
('Zewditu Gebre', 'Jegol Wall, Harar', 955556677),
('Kaleb Tesfaye', 'Mekele Mountain Road', 966667788),
('Selamawit Mulu', 'Omo River Road, Jinka', 977778899),
('Jahmarley Asnake', 'Shashemene Main Street', 988889900),
('Marta Girma', 'Lalibela Rock Church Area', 999990011),
('Dawit Hailu', 'Dire Dawa Railway Station', 910001122);

INSERT INTO Warehouse (Capacity, Location, ManagerID) VALUES
(5000, 'Addis Ababa', 1),
(3000, 'Gondar', 2),
(4000, 'Bahir Dar', 3),
(2500, 'Hawassa', 4),
(3500, 'Harar', 5),
(2000, 'Mekele', 6),
(1500, 'Jinka', 7),
(1800, 'Shashemene', 8),
(2200, 'Lalibela', 9),
(2800, 'Dire Dawa', 10);

INSERT INTO Vehicle (PlateNumber, VehicleType, VehicleStatus, Capacity, SupplierID) VALUES
('AA-1234', 'Isuzu Truck', 'Available', 2000, 1),
('GO-5678', 'Mercedes Cargo', 'In Transit', 1500, 2),
('BD-9012', 'Minibus', 'Available', 1000, 3),
('HA-3456', 'Pickup Truck', 'Maintenance', 800, 4),
('HR-7890', 'Donkey Cart', 'Available', 500, 5),
('ME-1234', 'Ford Truck', 'Available', 1200, 6),
('JI-5678', 'Land Cruiser', 'In Transit', 900, 7),
('SH-9012', 'Motorcycle Trailer', 'Available', 300, 8),
('LL-3456', 'Hand Cart', 'Available', 200, 9),
('DD-7890', 'Hyundai Truck', 'Available', 1800, 10);

INSERT INTO Driver (PhoneNumber, LicenseNumber, AssignedDate, DriverStatus, SupplierID, VehicleID) VALUES
('0911223344', 'ETH-DRIV-001', '2023-01-15', 'Active', 1, 1),
('0922334455', 'ETH-DRIV-002', '2023-02-20', 'Active', 2, 2),
('0933445566', 'ETH-DRIV-003', '2023-03-10', 'On Leave', 3, 3),
('0944556677', 'ETH-DRIV-004', '2023-04-05', 'Active', 4, 4),
('0955667788', 'ETH-DRIV-005', '2023-05-12', 'Active', 5, 5),
('0966778899', 'ETH-DRIV-006', '2023-06-18', 'In Transit', 6, 6),
('0977889900', 'ETH-DRIV-007', '2023-07-22', 'Active', 7, 7),
('0988990011', 'ETH-DRIV-008', '2023-08-30', 'Maintenance', 8, 8),
('0999001122', 'ETH-DRIV-009', '2023-09-14', 'Active', 9, 9),
('0910001122', 'ETH-DRIV-010', '2023-10-25', 'Active', 10, 10);

INSERT INTO Route (StartLocation, FinalLocation, DistanceInKM, EstimatedTime) VALUES
('Addis Ababa', 'Gondar', 650, 12),
('Gondar', 'Bahir Dar', 180, 4),
('Bahir Dar', 'Addis Ababa', 570, 10),
('Hawassa', 'Addis Ababa', 275, 5),
('Harar', 'Dire Dawa', 50, 1),
('Mekele', 'Addis Ababa', 780, 14),
('Jinka', 'Hawassa', 450, 8),
('Shashemene', 'Addis Ababa', 250, 4),
('Lalibela', 'Gondar', 300, 6),
('Dire Dawa', 'Harar', 50, 1);

INSERT INTO Package (SupplierID, ReceiverID, Weight, DeliveryLocation, PackageStatus, Price) VALUES
(1, 1, 50.00, 'Addis Ababa', 'Delivered', 15000.00),
(2, 2, 30.50, 'Gondar', 'In Transit', 7500.00),
(3, 3, 75.00, 'Bahir Dar', 'Pending', 9000.00),
(4, 4, 40.25, 'Hawassa', 'Delivered', 6500.00),
(5, 5, 25.75, 'Harar', 'Processing', 12000.00),
(6, 6, 60.00, 'Mekele', 'Delivered', 8500.00),
(7, 7, 15.50, 'Jinka', 'In Transit', 4500.00),
(8, 8, 35.00, 'Shashemene', 'Pending', 5500.00),
(9, 9, 20.00, 'Lalibela', 'Delivered', 9500.00),
(10, 10, 100.00, 'Dire Dawa', 'Processing', 18000.00);

INSERT INTO Orders (ReceiverID, OrderDate) VALUES
(1, '2012-09-11'),  
(2, '2013-09-27'),   
(3, '2014-01-07'),   
(4, '2014-01-19'),   
(5, '2013-03-02'),  
(6, '2013-05-28'),  
(7, '2016-04-14'),   
(8, '2017-04-16'),     
(9, '2017-08-19'),   
(10, '2017-10-26');  

INSERT INTO OrderPackage (OrderID, PackageID, Quantity) VALUES
(1, 1, 5),
(2, 2, 3),
(3, 3, 10),
(4, 4, 8),
(5, 5, 2),
(6, 6, 7),
(7, 7, 4),
(8, 8, 6),
(9, 9, 1),
(10, 10, 12);

INSERT INTO Shipment (DriverID, VehicleID, PackageID, DepartureTime, DeliveryDate, TransportDate, TransportStatus) VALUES
(1, 1, 1, '2023-09-12 08:00:00', '2023-09-14', '2023-09-12', 'Delivered'),
(2, 2, 2, '2023-09-28 07:30:00', NULL, '2023-09-28', 'In Transit'),
(3, 3, 3, '2024-01-08 09:00:00', NULL, '2024-01-08', 'Pending'),
(4, 4, 4, '2024-01-20 06:00:00', '2024-01-21', '2024-01-20', 'Delivered'),
(5, 5, 5, '2023-03-03 10:00:00', '2023-03-05', '2023-03-03', 'Delivered'),
(6, 6, 6, '2023-05-29 11:00:00', '2023-05-30', '2023-05-29', 'Delivered'),
(7, 7, 7, '2023-04-15 05:30:00', NULL, '2023-04-15', 'In Transit'),
(8, 8, 8, '2023-04-17 07:00:00', '2023-04-18', '2023-04-17', 'Delivered'),
(9, 9, 9, '2023-08-20 08:30:00', '2023-08-22', '2023-08-20', 'Delivered'),
(10, 10, 10, '2023-10-27 06:30:00', NULL, '2023-10-27', 'In Transit');

INSERT INTO Payment (OrderID, PaymentMethod, Price, PaymentStatus, PaymentDate) VALUES
(1, 'Telebirr Mobile', 75000.00, 'Paid', '2023-09-10'),
(2, 'Cash', 22500.00, 'Pending', NULL),
(3, 'Bank Transfer', 90000.00, 'Paid', '2024-01-06'),
(4, 'Telebirr Mobile', 52000.00, 'Paid', '2024-01-18'),
(5, 'Cash', 24000.00, 'Paid', '2023-03-01'),
(6, 'Cheque', 59500.00, 'Paid', '2023-05-27'),
(7, 'Cash', 18000.00, 'Pending', NULL),
(8, 'Telebirr Mobile', 33000.00, 'Paid', '2023-04-15'),
(9, 'Cash', 9500.00, 'Paid', '2023-08-18'),
(10, 'Bank Transfer', 216000.00, 'Pending', NULL);



SELECT * FROM Supplier;
SELECT * FROM Receiver;
SELECT * FROM Manager;
SELECT * FROM Warehouse;
SELECT * FROM Vehicle;
SELECT * FROM Driver;
SELECT * FROM Route;
SELECT * FROM Package;
SELECT * FROM Orders;
SELECT * FROM OrderPackage;
SELECT * FROM Shipment;
SELECT * FROM Payment;



-- triggers


DELIMITER //

CREATE TRIGGER SupplierAdded
AFTER INSERT ON Supplier
FOR EACH ROW
BEGIN
    INSERT INTO SuppliersName(SupplierName)
    VALUES (NEW.SupplierName);
END;
//

CREATE TRIGGER SupplierUpdated
AFTER UPDATE ON Supplier
FOR EACH ROW
BEGIN
    UPDATE SuppliersName 
    SET SupplierName = NEW.SupplierName
    WHERE SupplierName = OLD.SupplierName;
END;
//

CREATE TRIGGER SupplierDeleted
AFTER DELETE ON Supplier
FOR EACH ROW
BEGIN
    DELETE FROM SuppliersName 
    WHERE SupplierName = OLD.SupplierName;
END;
//

DELIMITER ;


-- view

CREATE VIEW PackageShipmentReport AS
SELECT 
    P.PackageID,
    P.DeliveryLocation,
    P.PackageStatus,
    P.Price,
    V.PlateNumber,
    S.DriverID,
    S.DepartureTime,
    S.DeliveryDate
FROM Package P
JOIN Shipment S ON P.PackageID = S.PackageID
JOIN Vehicle V ON S.VehicleID = V.VehicleID
WHERE P.Price > (
    SELECT AVG(Price) FROM Package
);

-- procedures

DELIMITER $$

CREATE PROCEDURE ShowDeliveredPackages()
BEGIN
    SELECT 
        PackageID, 
        DeliveryLocation, 
        PackageStatus, 
        Price 
    FROM Package 
    WHERE PackageStatus = 'Delivered';
END $$

DELIMITER ;

CALL ShowDeliveredPackages();

DELIMITER $$

CREATE PROCEDURE ShowShipmentsByDriver(IN driver_id INT)
BEGIN
    SELECT 
        ShipmentID,
        PackageID,
        DepartureTime,
        DeliveryDate,
        TransportStatus
    FROM Shipment
    WHERE DriverID = driver_id;
END $$

DELIMITER ;

CALL ShowShipmentsByDriver(3);

-- Transaction
START TRANSACTION;

UPDATE Package
SET PackageStatus = 'Shipped'
WHERE PackageID = 4;

UPDATE Warehouse
SET Capacity = Capacity - 1
WHERE WarehouseID = 2;

COMMIT;


CREATE USER 'Abebe'@'localhost' IDENTIFIED BY 'Abe123';

GRANT INSERT, UPDATE ON NationalLogestics.Package TO 'Abebe'@'localhost';

REVOKE INSERT, UPDATE ON NationalLogestics.Package FROM 'Abebe'@'localhost';


-- track changes

CREATE TABLE PackageAudit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    PackageID INT,
    DeletedAt DATETIME,
    DeletedBy VARCHAR(100)
);

DELIMITER $$

CREATE TRIGGER AffterPackageDeleted
AFTER DELETE ON Package
FOR EACH ROW
BEGIN
    INSERT INTO PackageAudit (PackageID, DeletedAt, DeletedBy)
    VALUES (OLD.PackageID, NOW(), CURRENT_USER());
END $$

DELIMITER ;



-- Logging 

SET GLOBAL general_log = ON;
SET GLOBAL general_log_file = 'C:/mysql_logs/general.log';
SHOW VARIABLES LIKE 'general_log%';