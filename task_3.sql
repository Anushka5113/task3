create database tasks;
use tasks;

#select
select * from `e_commerce`;


#where
select `Order id` ,`customer name`,country,sales  from `e_commerce`
where country ="United States";

#sum
select sum(quantity) from e_commerce;

#avg
select sum(round(`shipping cost`)) from e_commerce;

#order by
select `Order ID`,`Customer Name`,Sales from e_commerce 
order by sales desc
limit 10;



#group by
select Category,SUM(quantity) as Total_quantity from e_commerce
group by Category 
order by Total_quantity ;



select `customer name`,avg(quantity) as avg_quantity from e_commerce
group by `Customer name`
order by avg_quantity desc;




select Region,Sum(quantity) as total_quantity from e_commerce
group by Region;


#Sub-queries
select  `customer name`,quantity from e_commerce
where
quantity >= (select(avg(quantity))  from e_commerce);



#View
create view high_cost as 
select `order id`,`customer name`,`shipping cost`,quantity from e_commerce
where `shipping cost` > 100;

select * from high_cost;




