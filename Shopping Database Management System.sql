CREATE DATABASE ShoppingDM;
USE ShoppingDM;
CREATE TABLE Customers (
    custID INT PRIMARY KEY,
    custName VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);
CREATE TABLE Categories (
    catID INT PRIMARY KEY,
    catName VARCHAR(60) NOT NULL UNIQUE
);
CREATE TABLE Products (
    proID INT PRIMARY KEY,
    proPrice DECIMAL(10,2) NOT NULL CHECK (proPrice >= 0),
    proName VARCHAR(60) NOT NULL,
    catID INT NOT NULL,
    FOREIGN KEY (catID) REFERENCES Categories(catID)
);
CREATE TABLE Orders (
    orderID INT PRIMARY KEY,
    custID INT NOT NULL,
    orderLocation VARCHAR(60),
    orderDate DATE NOT NULL,
    FOREIGN KEY (custID) REFERENCES Customers(custID)
);
CREATE TABLE Payments (
    payID INT PRIMARY KEY,
    payAmount DECIMAL(10,2) NOT NULL CHECK (payAmount >= 0),
    payStatus VARCHAR(30) NOT NULL,
    orderID INT NOT NULL UNIQUE,
    FOREIGN KEY (orderID) REFERENCES Orders(orderID)
);
CREATE TABLE OrderDetails (
    detailID INT PRIMARY KEY,
    orderID INT NOT NULL,
    proID INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unitPrice DECIMAL(10,2) NOT NULL CHECK (unitPrice >= 0),
    FOREIGN KEY (orderID) REFERENCES Orders(orderID),
    FOREIGN KEY (proID) REFERENCES Products(proID),
    UNIQUE (orderID, proID)
);
CREATE TABLE Shipping (
    shippingID INT PRIMARY KEY,
    orderID INT NOT NULL UNIQUE,
    shippingAddress VARCHAR(150) NOT NULL,
    shippingStatus VARCHAR(30) NOT NULL,
    dispatchDate DATE,
    deliveryDate DATE,
    CHECK (deliveryDate IS NULL OR dispatchDate IS NULL OR deliveryDate >= dispatchDate),
    FOREIGN KEY (orderID) REFERENCES Orders(orderID)
);
INSERT INTO Customers VALUES
(1,'Ahmed Ali','ahmed1@abc.com','03001111111'),
(2,'Usnan Khan','usman2@def.com','03002222222'),
(3,'Ali Raza','ali3@ghi.com','03003333333'),
(4,'Haseeb Malik','haseeb4@jkl.com','03004444444'),
(5,'Bilal Ahmed','bilal5@mno.com','03005555555'),
(6,'Bisma Noor','bisma6@pqr.com','03006666666'),
(7,'Usman Tariq','usman7@stv.com','03007777777'),
(8,'Umair Shah','umair8@uwx.com','03008888888'),
(9,'Zain Khan','zainl9@xyz.com','03009999999'),
(10,'Ch Asif','asif10@abc.com','03001010101');
INSERT INTO Categories VALUES
(1,'Electronics'),
(2,'Accessories'),
(3,'Fashion'),
(4,'Living Area'),
(5,'Sports'),
(6,'Books'),
(7,'Cosmetics'),
(8,'Toys'),
(9,'Groceries'),
(10,'Health');
INSERT INTO Products VALUES
(1,75000.00,'Laptop',1),
(2,45000.00,'Mobile',1),
(3,30000.00,'Tablet',1),
(4,8000.00,'Headphones',2),
(5,2500.00,'Mouse',2),
(6,3500.00,'Keyboard',2),
(7,1500.00,'Charger',2),
(8,12000.00,'Smart Watch',1),
(9,4000.00,'Power Bank',2),
(10,5000.00,'Bag',3);
INSERT INTO Orders VALUES
(101,1,'Rawalpindi','2026-12-01'),
(102,2,'Islamabad','2026-12-03'),
(103,3,'Rawalpindi','2026-12-05'),
(104,4,'Lahore','2026-12-07'),
(105,5,'Karachi','2026-12-10'),
(106,6,'Rawalpindi','2026-12-12'),
(107,7,'Islamabad','2026-12-14'),
(108,8,'Lahore','2026-12-16'),
(109,9,'Karachi','2026-12-18'),
(110,10,'Rawalpindi','2026-12-20');
INSERT INTO Payments VALUES
(1,75000.00,'Paid',101),
(2,45000.00,'Paid',102),
(3,60000.00,'Paid',103),
(4,12000.00,'Pending',104),
(5,55000.00,'Paid',105),
(6,28000.00,'Pending',106),
(7,62000.00,'Paid',107),
(8,47000.00,'Paid',108),
(9,39000.00,'Pending',109),
(10,25000.00,'Paid',110);
INSERT INTO OrderDetails VALUES
(1,101,1,1,75000.00),
(2,102,2,1,45000.00),
(3,103,3,2,30000.00),
(4,104,4,1,8000.00),
(5,105,8,3,12000.00),
(6,106,1,1,75000.00),
(7,107,5,2,2500.00),
(8,108,6,2,3500.00),
(9,109,9,1,4000.00),
(10,110,10,1,5000.00);
INSERT INTO Shipping VALUES
(1,101,'house 1, Rawalpindi','Delivered','2026-12-02','2026-12-04'),
(2,102,'house 2, Islamabad','Delivered','2026-12-04','2026-12-06'),
(3,103,'house 3, Rawalpindi','Delivered','2026-12-06','2026-12-08'),
(4,104,'house 4, Lahore','In Transit','2026-12-08',NULL),
(5,105,'house 5, Karachi','Delivered','2026-12-11','2026-12-14'),
(6,106,'house 6, Rawalpindi','Processing',NULL,NULL),
(7,107,'house 7, Islamabad','Delivered','2026-12-15','2026-12-17'),
(8,108,'house 8, Lahore','In Transit','2026-12-17',NULL),
(9,109,'house 9, Karachi','Processing',NULL,NULL),
(10,110,'house 10, Rawalpindi','Delivered','2026-12-21','2026-12-23');
SELECT * FROM Products WHERE proPrice > 10000;
SELECT * FROM Orders WHERE orderLocation = 'Rawalpindi';
INSERT INTO Customers (custID, custName, email, phone)
VALUES (11, 'New Customer', 'new@customer.com', '03001111112');
INSERT INTO Categories (catID, catName) VALUES (11, 'Stationary');
UPDATE Products SET proPrice = 96000.00 WHERE proID = 2;
UPDATE Shipping SET shippingStatus = 'Delivered' WHERE shippingID = 4; 
DELETE FROM Customers WHERE custID = 11;
DELETE FROM Categories WHERE catID = 11;
SELECT Orders.orderID, Customers.custName, Orders.orderDate
FROM Orders JOIN Customers ON Orders.custID = Customers.custID;
SELECT * FROM Products RIGHT JOIN OrderDetails 
ON Products.proID = OrderDetails.proID;
SELECT custID, COUNT(orderID) AS totalOrders FROM Orders
GROUP BY custID;
SELECT payStatus, SUM(payAmount) AS TotalAmount FROM Payments
GROUP BY payStatus;
SELECT COUNT(*) AS totalProducts, AVG(proPrice) AS averagePrice,
MAX(proPrice) AS highestPrice, MIN(proPrice) AS lowestPrice
FROM Products;