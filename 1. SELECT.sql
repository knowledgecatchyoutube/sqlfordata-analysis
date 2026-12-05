SHOW Tables;
DESCRIBE geo;
DESCRIBE people;


-- SELECT Statement

-- Query-1
SELECT * FROM geo LIMIT 5;
SELECT * FROM people LIMIT 5;
SELECT * FROM products LIMIT 5;
SELECT * FROM Sales LIMIT 5;

-- Query-2
SELECT Customers, Amount, Boxes
FROM Sales;

-- Query-3
SELECT Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales;




