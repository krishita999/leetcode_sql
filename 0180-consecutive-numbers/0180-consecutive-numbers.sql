# Write your MySQL query statement below
with groupset as (
    select num , id - row_number() over (partition by num order by id) as 'grp'
    from Logs
) 
select distinct num as 'ConsecutiveNums'
from groupset
group by num,grp
having count(*) >=3;