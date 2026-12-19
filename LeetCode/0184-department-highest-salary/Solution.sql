# Write your MySQL query statement below
/*SELECT d.name AS Department, e.name AS Employee , e.salary
FROM Employee e
JOIN Department d
ON e.departmentId = d.id
   
#upto here we get outptut of departmentid, name and salary we will join and then now we have to group using departmentid and their salary 
JOIN(
SELECT departmentId, MAX(salary) AS max_salary
FROM Employee
GROUP BY departmentId
) h
ON e.departmentId = h.departmentId
AND
e.salary = h.max_salary */


WITH Rankedsalaries AS(
    SELECT d.name AS Department, e.name AS Employee, e.salary AS Salary,
    DENSE_RANK() OVER(
          PARTITION  BY d.id
          ORDER BY e.salary DESC
    )AS rnk
    FROM Employee e
    LEFT JOIN Department d
    ON e.departmentId = d.id
)

SELECT Department, Employee, Salary
FROM Rankedsalaries
WHERE rnk =1;