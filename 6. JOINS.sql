-- JOINS

-- Query-1
SELECT S.SPID, P.Salesperson, S.Amount, S.Boxes
FROM Sales AS S
JOIN People AS P
	ON S.SPID = P.SPID;
    
-- Query-2 ==> Left Join
SELECT PID
FROM Products;

SELECT PID
FROM Sales
ORDER BY PID;

SELECT P.PID, P.Product, S.Amount
FROM Products P
LEFT JOIN Sales S ON P.PID = S.PID
WHERE S.Amount IS Null
ORDER BY P.PID;

-- Query-3 ==> Multiple Tables
SELECT P.Salesperson, PR.Product, S.Amount, S.Boxes, G.Geo
FROM Sales S
JOIN People P ON S.SPID = P.SPID
JOIN Products PR ON S.PID = PR.PID
JOIN Geo G ON S.GeoID = G.GeoID;

-- Query-4 ==> Multiple Tables with Filters
SELECT P.Salesperson, PR.Product, S.Amount, S.Boxes, G.Geo
FROM Sales S
JOIN People P ON S.SPID = P.SPID
JOIN Products PR ON S.PID = PR.PID
JOIN Geo G ON S.GeoID = G.GeoID
WHERE S.Amount < 500;

-- Query-4 ==> ALITER
SELECT P.Salesperson, PR.Product, S.Amount, S.Boxes, G.Geo
FROM Sales S
JOIN People P ON S.SPID = P.SPID AND S.Amount < 500
JOIN Products PR ON S.PID = PR.PID
JOIN Geo G ON S.GeoID = G.GeoID;

-- Query-5
SELECT P.Salesperson, PR.Product, S.Amount, S.Boxes, G.Geo
FROM Sales S
JOIN People P ON S.SPID = P.SPID 
JOIN Products PR ON S.PID = PR.PID
JOIN Geo G ON S.GeoID = G.GeoID
WHERE S.Amount < 500 AND G.Geo = 'Japan';

-- Query-5 ==> ALITER
SELECT P.Salesperson, PR.Product, S.Amount, S.Boxes, G.Geo
FROM Sales S
JOIN People P ON S.SPID = P.SPID AND S.Amount < 500
JOIN Products PR ON S.PID = PR.PID
JOIN Geo G ON S.GeoID = G.GeoID AND G.Geo = 'Japan';

