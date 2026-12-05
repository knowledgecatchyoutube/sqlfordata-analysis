-- CASE Operator

-- Query-1
-- If no of boxes < 100 ==> Small Orders
-- If no of boxes between 101 and 500 ==> Medium Orders
-- If no of boxes > 500 ==> Big Orders
-- Anything Else ==> NA
SELECT *,
	CASE 
		WHEN Boxes < 100 THEN 'Small Orders'
        WHEN Boxes BETWEEN 101 AND 500 THEN 'Medium Orders'
        WHEN Boxes > 500 THEN 'Big Orders'
	END AS 'Order Details'
FROM Sales;

-- Query-2
SELECT Amount,
	CASE 
		WHEN Amount < 1000 THEN 'Economical'
        WHEN Amount BETWEEN 1001 AND 5000 THEN 'Medium'
        WHEN Amount > 5000 THEN 'Expensive'
        ELSE 'NA'
	END AS 'Details'
FROM Sales;
