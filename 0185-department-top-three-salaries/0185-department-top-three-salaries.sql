# Write your MySQL query statement below
with cte as(
    select d.name as 'Department' ,
    e.name as 'Employee',
    e.salary as 'Salary',
    dense_rank() over (partition by d.id order by e.salary desc) as rnk
    from Employee as e
    join Department as d 
    on e.departmentId = d.id
)
select Department, Employee,salary
from cte
where rnk <=3;