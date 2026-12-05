-- ORDER BY Clause

-- Query-1
SELECT Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE Boxes < 100
ORDER BY Boxes DESC
LIMIT 3;

-- Query-2
SELECT Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE Boxes < 100
ORDER BY Boxes;