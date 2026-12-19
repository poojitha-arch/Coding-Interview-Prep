# Write your MySQL query statement below
/* we have to find the value of next num if value is first three values same ani kakunte that means we should interate through */

WITH cte AS(
    SELECT num, 
    LAG(num) OVER(ORDER BY id) AS prev_num,
    LEAD(num) OVER(ORDER BY id) AS next_num
    FROM Logs
)

SELECT DISTINCT num AS ConsecutiveNums
FROM cte
WHERE num = prev_num
AND num = next_num