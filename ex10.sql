
SELECT
    building,
    SUM(capacity) AS total_capacity
FROM ROOM
GROUP BY building
ORDER BY building;
