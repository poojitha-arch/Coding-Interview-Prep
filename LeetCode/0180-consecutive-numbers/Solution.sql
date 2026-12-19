# Write your MySQL query statement below
/* we have to find the value of next num if value is first three values same ani kakunte that means we should interate through */

WITH cte AS(
    SELECT num, 
   id - ROW_NUMBER() OVER(PARTITION BY num 
                         ORDER BY id) diff
    FROM Logs
)

SELECT DISTINCT num AS ConsecutiveNums
FROM cte
GROUP BY diff , num
HAVING COUNT(*) >= 3