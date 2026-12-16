SELECT Player, Squad, Ast
FROM players
ORDER BY Ast DESC
LIMIT 10;
SELECT Player, Squad, Age
FROM players
WHERE Age > 25;
SELECT
    Squad,
    SUM(Gls) AS Total_Goals
FROM players
GROUP BY Squad
HAVING SUM(Gls) > 20;
SELECT
    Squad,
    COUNT(*) AS Experienced_Players
FROM players
WHERE Age > 25
GROUP BY Squad
HAVING COUNT(*) > 10
ORDER BY Experienced_Players DESC;
SELECT
    Players.Player,
    Clubs.Squad
FROM Players
INNER JOIN Clubs
ON Players.Squad_ID = Clubs.Squad_ID;
SELECT
    c.Customer_ID,
    c.Customer_Name
FROM Customers AS c
LEFT JOIN Orders AS o
ON c.Customer_ID = o.Customer_ID
WHERE o.Customer_ID IS NULL;
SELECT Player, Squad, Ast
FROM players
WHERE Ast IS NULL;
SELECT Player, Squad, Ast
FROM players
WHERE Ast IS NOT NULL
LIMIT 10;
query = """
SELECT Player, Squad, Gls
FROM players
WHERE Gls < (
    SELECT AVG(Gls)
    FROM players
)
ORDER BY Gls DESC;
SELECT Player, Squad, Gls
FROM players
ORDER BY Gls DESC;