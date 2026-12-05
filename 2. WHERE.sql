-- WHERE Clause

-- Query-1
SELECT Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE Boxes < 100;

-- Query-2
SELECT Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE ROUND(Amount/Boxes, 2) < 20;

-- Query-3
SELECT GeoID, Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE GeoID = 'G4';

-- Query-4
SELECT GeoID, Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE GeoID = 'G4' OR GeoID = 'G5' OR GeoID = 'G3';

-- Query-4 --ALITER
SELECT GeoID, Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE GeoID IN ('G3','G4','G5') AND Boxes < 100
ORDER BY GeoID DESC;

-- Query-5
SELECT GeoID, Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE GeoID IN ('G3','G4','G5') AND (Boxes >= 20 AND Boxes <= 60)
ORDER BY GeoID DESC;

-- Query-5 -- ALITER
SELECT GeoID, Customers, Amount, Boxes, ROUND(Amount/Boxes, 2) AS `Amount per Box`
FROM Sales
WHERE GeoID IN ('G3','G4','G5') AND Boxes BETWEEN 20 AND 60
ORDER BY GeoID DESC;

-- Query-6
SELECT *
FROM Sales
WHERE SaleDate < '2025-01-01';

-- Query-6 -- ALITER
SELECT *
FROM Sales
WHERE YEAR(SaleDate) = '2024';