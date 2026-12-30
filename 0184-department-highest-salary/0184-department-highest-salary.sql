# Write your MySQL query statement below
with cte as(
    select e.name as 'Employee', e.salary as 'Salary', d.name as 'Department',
    DENSE_RANK() over (partition by d.id order by e.salary desc) as rnk
    from Employee as e
    join Department as d
    on e.departmentid = d.id
)
select Department , Employee , Salary
from cte
where rnk = 1;