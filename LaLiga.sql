
SELECT
    Player,
    Squad,
    Ast
FROM players
ORDER BY Ast DESC
LIMIT 10;

SELECT
    Player,
    Squad,
    Age
FROM players
WHERE Age > 25
ORDER BY Age DESC;

SELECT
    Squad,
    SUM(Gls) AS Total_Goals
FROM players
GROUP BY Squad
HAVING SUM(Gls) > 20
ORDER BY Total_Goals DESC;

SELECT
    Squad,
    COUNT(*) AS Experienced_Players
FROM players
WHERE Age > 25
GROUP BY Squad
HAVING COUNT(*) > 10
ORDER BY Experienced_Players DESC;

SELECT
    p.Player,
    c.Squad
FROM Players AS p
INNER JOIN Clubs AS c
    ON p.Squad_ID = c.Squad_ID;

SELECT
    Player,
    Squad,
    Ast
FROM players
WHERE Ast IS NULL;

SELECT
    Player,
    Squad,
    Ast
FROM players
WHERE Ast IS NOT NULL
ORDER BY Ast DESC
LIMIT 10;

SELECT
    Player,
    Squad,
    Gls
FROM players
WHERE Gls < (
    SELECT AVG(Gls)
    FROM players
)
ORDER BY Gls DESC;

SELECT
    Player,
    Squad,
    Gls
FROM players
ORDER BY Gls DESC
LIMIT 10;
