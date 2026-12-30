Create database Najd_delights;

use Najd_delights;




create table Staff (
    Staff_ID INT,
    Fname VARCHAR(60),
    Lname VARCHAR(60),
    Phone VARCHAR(20),
    Role ENUM('Chef','waiter','Cashier')
    );

create table Orders (
    Order_ID INT,
    Customer_ID INT,
    Staff_ID INT,
    Order_DateTime datetime,
    Order_Type ENUM('Dine_in','Takeaway'),
    Payment_Method ENUM('Cash','Card'),
    Total_Amount DECIMAL(8,2)
    );
    
create table Dish (
	Dish_ID INT,
    Dish_Name VARCHAR(100),
    Category ENUM('Appetizer','Main_Dish','Dessert','Drink'),
    Price DECIMAL(6,2)
    );
    
create table Order_Details (
    Order_ID INT,
    Dish_ID INT,
    Quantity INT
    );
    
create table Customer (
    Customer_ID INT,
    Fname VARCHAR(60),
    Lname VARCHAR(60),
    Phone VARCHAR(20)
    );
    
show tables;

ALTER TABLE Customer
ADD Email VARCHAR(100);

ALTER TABLE Customer 
RENAME COLUMN Phone to Phone_Number;

ALTER TABLE Customer
MODIFY COLUMN Phone_Number VARCHAR(10);

DESCRIBE Customer;

show tables;
describe Staff;
Insert into Customer(Customer_ID,Fname,Lname,Phone_Number)
value (1,'Sara Ahmed','Ahmed',0551234567),
(2,'Khalid Ali','Ali',0569876543),
(3,'Mona Hassan','Hassan',0571122334),
(4,'Omar Saleh','Saleh',0589988776);

Insert into Staff(Staff_ID,Fname,Lname,Phone,Role)
value (1,'Saleh','Yasser','0555551234','Chef'),
(2,'Omar','Majed','0562223344','Chef'),
(3,'Yuosuf','Ahmad','0573334455','Waiter'),
(4,'Salem','Abdullah','0584445566','Cashier');

Insert into Dish(Dish_ID,Dish_Name,Category,Price)
value (1,'Kabsa','Main_Dish',25.00),
(2,'Samboosa','Appetizer',10.00),
(3,'Basboosa','Dessert',15.00),
(4,'Saudi Cocktail','Drink',5.00);

Insert into Orders(Order_ID,Customer_ID,Staff_ID,Order_DateTime,Order_Type,Payment_Method,Total_Amount)
value (1, 1, 3, '2025-09-25 13:30:00', 'Dine_in', 'Cash', 60.00),
(2, 2, 3, '2025-09-25 14:00:00', 'Takeaway', 'Card', 35.00),
(3, 3, 4, '2025-09-26 12:15:00', 'Dine_in', 'Cash', 25.00),
(4, 4, 2, '2025-09-26 15:45:00', 'Takeaway', 'Cash', 15.00);

Insert into Order_Details 
value (1,1,2),
(1,3,1),
(2, 2, 1),-- Order 2: 1 Samboosa 
(2, 4, 2),-- Order 2: 2 Saudi Cocktail 
(3, 1, 1),-- Order 3: 1 Kabsa 
(3, 2, 1),-- Order 3: 1 Samboosa 
(4, 3, 2);

Select * From Customer;

Select Fname,Lname,Role
From Staff;

Select Dish_Name,Price From Dish 
Where  Price<15;

Set SQL_SAFE_UPDATES=0;
UPDATE Customer 
SET Phone_Number = '0500001111' 
WHERE Customer_ID = 3;

Alter Table Customer 
Add primary key (Customer_ID);

Describe Customer;

Alter Table Orders
Add Foreign key (Customer_ID) REFERENCES Customer(Customer_ID);

Describe Orders;

Alter Table Customer
Modify Column Fname varchar(60) NOT NULL,
Modify Column Lname varchar(60) NOT NULL,
Modify Column Phone_Number varchar(10) NOT NULL;

Describe Customer;

Alter Table Customer 
ADD Unique (Phone_Number);

Describe Customer;

ALTER TABLE Dish 
ADD CHECK (Dish_Price > 0);

Alter Table Orders 
Alter Payment_Method SET DEFAULT 'Card';

Describe Orders;

Select MIN(Total_Amount)
From Orders Where Order_Type = 'Dine_in';

Select MIN(Total_Amount) AS  min_order 
FROM Orders WHERE Order_Type = 'Dine_in';

SELECT MAX(Total_Amount) AS max_order 
FROM Orders;

SELECT MIN(Total_Amount) AS min_order, 
MAX(Total_Amount) AS max_order 
FROM Orders 
WHERE Order_Type= 'takeaway';

SELECT COUNT(*) AS total_orders 
FROM Orders;

SELECT COUNT(Order_Type) AS takeaway_orders 
FROM Orders 
WHERE Order_Type = 'takeaway';

SELECT COUNT(DISTINCT Customer_ID) AS customers 
FROM Orders;

SELECT SUM(Quantity) AS total_dishes_sold 
FROM Order_Details;

SELECT AVG(Total_Amount) AS avg_order_value 
FROM Orders;

SELECT Role, COUNT(*) AS total_staff 
FROM Staff 
GROUP BY Role;


SELECT Dish_Name,Price 
FROM Dish 
WHERE Price > (SELECT AVG(Price) FROM Dish);

SELECT Fname, Lname 
FROM Customer 
WHERE Customer_ID IN (SELECT Customer_ID FROM Orders);

CREATE VIEW DineIn_Orders AS 
SELECT Order_ID, Customer_ID, Total_Amount 
FROM Orders 
WHERE Order_Type= 'Dine_in';

SELECT * FROM DineIn_Orders;

CREATE OR REPLACE VIEW DineIn_Orders AS 
SELECT Order_ID, Customer_ID, Total_Amount, Payment_Method 
FROM Orders 
WHERE Order_Type= 'Dine_in';

SELECT * FROM DineIn_Orders;

SELECT Orders.Order_ID,  Orders.Order_DateTime,  
Customer.Fname AS Customer_FirstName, 
Customer.Lname AS Customer_LastName, Orders.Total_Amount 
FROM Orders 
INNER JOIN Customer ON Orders.Customer_ID = 
Customer.Customer_ID;

SELECT o.Order_ID,  o.Order_DateTime,  c.Fname AS 
Customer_FisrtName, c.Lname AS Customer_LasrtName, 
o.Total_Amount 
FROM Orders o 
INNER JOIN Customer c ON o.Customer_ID = c.Customer_ID;

SELECT Orders.Order_ID,  Orders.Order_DateTime, Customer.Fname AS 
Customer_FirstName, Staff.FName As Staff_FirstName, 
Orders.Total_Amount 
FROM Orders 
JOIN Customer ON Orders.Customer_ID = Customer.Customer_ID 
JOIN Staff ON Orders.Staff_ID = Staff.Staff_ID;

SELECT d.Dish_Name, od.Order_ID 
FROM Dish d LEFT JOIN Order_Details od ON d.Dish_ID = od.Dish_ID;

SELECT o.Order_ID, s.Fname AS Staff_FistName, s.Lname AS 
Staff_LastName 
FROM Orders o RIGHT JOIN Staff s ON o.Staff_ID = s.Staff_ID;

SELECT o.Order_ID, s.Fname AS Staff_FistName, s.Lname AS 
Staff_LastName 
FROM Staff s LEFT JOIN Orders o ON  s.Staff_ID=o.Staff_ID;

CREATE INDEX idx_staff
ON Orders (Staff_ID);

SHOW INDEX FROM Orders;

ALTER TABLE Orders
DROP INDEX idx_staff;





