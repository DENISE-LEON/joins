USE northwind;

-- question 1
SELECT productID, productName, UnitPrice,CategoryName
FROM products p
JOIN Categories c ON p.CategoryID = c.CategoryID
ORDER BY 
CategoryName,
ProductName;

-- question 2
SELECT productID, productName, UnitPrice, CompanyName
FROM products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE UnitPrice > 75
ORDER BY
productName;

-- question 3 
-- join at prod and suppl at supplierID and CatID
SELECT productID, productName, UnitPrice, CategoryName, CompanyName
FROM products p 
JOIN Categories c ON p.CategoryID = c.CategoryID
JOIN suppliers s ON p.SupplierID = s.SupplierID
ORDER BY 
ProductName;

-- question 4
SELECT productName, CategoryName
FROM products p
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE UnitPrice = (
	SELECT MAX(unitPrice)
    FROM products);
    
-- question 5 
-- join on shipperID/ShipVia
SELECT OrderID, ShipName, ShipAddress, CompanyName, ShipCountry
FROM Orders o
JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE ShipCountry = "Germany";

-- question 6 
-- join on orderID and prodID
SELECT o.OrderID, OrderDate, ShipName, ShipAddress
FROM Orders o
JOIN `Order Details` od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE ProductName = "Sasquatch Ale";

