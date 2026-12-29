# Write your MySQL query statement below
with cte as(
    select email , count(email) as 'Email_count'
    from Person
    group by email
)
select email as 'Email'
from cte
where Email_count > 1;