USE northwind;

-- 1. How many suppliers are there? Use a query!

SELECT COUNT(*) AS total_suppliers
FROM suppliers;

-- 2. What is the sum of all the employee's salaries?

SELECT SUM(Salary) AS total_all_employee_salaries
FROM employees;

-- 3. What is the price of the cheapest item that Northwind sells?

SELECT MIN(UnitPrice) AS cheapest_item
FROM products;

-- 4. What is the average price of items that Northwind sells

SELECT AVG(UnitPrice) AS avg_price_item
FROM products;

-- 5. What is the price of the most expensive item that Northwind sells

SELECT MAX(UnitPrice) AS max_price_item
FROM products;

-- 6. What is the supplier ID of each supplier and the number of items they
-- supply? You can answer this query by only looking at the Products table.

SELECT SupplierID, COUNT(*) AS each_item_supply
FROM products
GROUP BY SupplierID;

-- 7. What is the category ID of each category and the average price of each item
-- in the category? You can answer this query by only looking at the Products
-- table
SELECT CategoryID, AVG(UnitPrice) AS avg_price_each_item
FROM products
group by CategoryID;

-- 8. For suppliers that provide at least 5 items to Northwind, what is the
-- supplier ID of each supplier and the number of items they supply? You
-- can answer this query by only looking at the Products table.

SELECT SupplierID, COUNT(*) AS each_item_supply
FROM products
GROUP BY SupplierID
HAVING each_item_supply >= 5;

-- 9. List the product id, product name, and inventory value (calculated by
-- multiplying unit price by the number of units on hand). Sort the results in
-- descending order by value. If two or more have the same value, order by
-- product name

SELECT ProductID, ProductName, (UnitPrice * UnitsInStock) AS Invetory_Values
FROM products
ORDER BY Invetory_Values DESC, ProductName ASC;


