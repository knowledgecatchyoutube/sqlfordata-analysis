-- Aggregate Functions

-- Query-1
SELECT P.PID, P.Product, S.Amount, S.Boxes, G.GeoID
FROM Products P
JOIN Sales S ON P.PID = S.PID
JOIN Geo G ON S.GeoID = G.GeoID
ORDER BY P.PID;

-- Query-2
SELECT P.PID, P.Product, SUM(S.Boxes) AS Boxes
FROM Products P
JOIN Sales S ON P.PID = S.PID
JOIN Geo G ON S.GeoID = G.GeoID
GROUP BY P.Product, P.PID
HAVING SUM(S.Boxes) < 100
ORDER BY P.PID;

-- Query-3
SELECT G.Geo, ROUND(AVG(S.Amount), 2) AS Average_Amount, SUM(S.Boxes) AS Total_Boxes
FROM Sales S
JOIN Geo G ON S.GeoID = G.GeoID
GROUP BY G.GeoID, G.Geo
ORDER BY G.GeoID;