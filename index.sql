use AKSU;

create index index1 on  course(id,name);

drop index index1 on course;

select * from product;

select id,name,
case
when amount>2000 then 'high'
when amount>1000 and amount<500 then 'medium'
when amount<500 then 'low'
else 'very low'
end as quality
from product;