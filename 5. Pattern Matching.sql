-- Pattern Matching --> LIKE Operator --> _ AND %

-- Query-1
SELECT *
FROM people
WHERE Salesperson LIKE 'A%';

-- Query-2
SELECT *
FROM people
WHERE Salesperson LIKE '%A';

-- Query-3
SELECT *
FROM people
WHERE Salesperson LIKE '%A%';

-- Query-4
SELECT *
FROM people
WHERE Salesperson LIKE '%c_';