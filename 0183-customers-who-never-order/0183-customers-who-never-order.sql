# Write your MySQL query statement below
with cte as(
select c.name as 'Customers', o.id as 'No'
from Customers as c
left join Orders as o
on c.id = o.customerId
)
select Customers
from cte
where No is null;