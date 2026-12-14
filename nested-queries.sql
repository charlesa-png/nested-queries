SELECT ProductName
FROM (products)
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM products);
/*SELECT OrderID, ShipName, ShipAddress
FROM (orders)
WHERE ShipVia = 3;*/
SELECT OrderID, ShipName, ShipAddress
FROM (orders)
WHERE ShipVia = (SELECT ShipperID FROM shippers WHERE CompanyName LIKE '%Federal Shipping%');
SELECT ORDERID
FROM (`order details`)
WHERE productID = (SELECT ProductID FROM products WHERE ProductName LIKE '%Sasquatch Ale%');
SELECT FirstName, LastName /*AS EmployeeName*/
FROM (employees)
WHERE EmployeeID = (SELECT EmployeeID FROM orders WHERE OrderID = 10266);
SELECT ContactName
FROM (customers)
WHERE CustomerID = (SELECT CustomerID FROM orders WHERE OrderID = 10266);