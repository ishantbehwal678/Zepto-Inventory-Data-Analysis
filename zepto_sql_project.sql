SELECT * FROM zepto_project.prod_data;

#added one column as SKU

alter table zepto_project.prod_data
add column sku_id int not null auto_increment 
primary key first;

select * from zepto_project.prod_data limit 10;

#check for null values

select * from zepto_project.prod_data
where Category is null
or
name is null
or
mrp is null
or
discountPercent is null
or
availableQuantity is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;

#different product categories

select distinct Category from zepto_project.prod_data
order by Category;

#product in stock and out of stock

select outOfStock,count(sku_id) from zepto_project.prod_data
group by outOfStock;

#product name present multiple times

select name,count(sku_id) from zepto_project.prod_data
group by name
having count(sku_id)>1
order by count(sku_id) desc;

#data cleaning

#product where price might be =0
select * from zepto_project.prod_data
where discountedSellingPrice = 0 or mrp = 0;

delete from zepto_project.prod_data
where sku_id = 3718;

#convert paise into rupees
SET SQL_SAFE_UPDATES = 0;

UPDATE zepto_project.prod_data
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;

SET SQL_SAFE_UPDATES = 1;

#1. Find the top 10 best value products based on the discount percentage?

select distinct name,mrp,discountPercent from zepto_project.prod_data
order by discountPercent desc
limit 10;

#2. What are the products with high mrp but out of stock?

select distinct name,mrp from zepto_project.prod_data
where outOfStock = 'TRUE'
order by mrp desc
limit 10;

#3. Calculate estimate revenue for each category?

select Category,sum(mrp * quantity) as revenue_by_category
from zepto_project.prod_data
group by Category
order by revenue_by_category desc;

#4. Find all products where mrp is greater than Rs500 and discount is less than 10%?

select distinct name,mrp,discountPercent from zepto_project.prod_data
where mrp > 500 and discountPercent < 10
order by mrp desc;

#5. Identify the top 5 categories offering the highest average discount percentage?

select category,round(avg(discountPercent),2) as avg_category_discount
from zepto_project.prod_data
group by Category
order by avg_category_discount desc
limit 5;

#6. Find the price per gram for products above 100g and sort by best value.

select distinct name,weightInGms,mrp/weightInGms as price_per_gram
from zepto_project.prod_data
where weightInGms > 100
order by weightInGms asc;

#7. Group the products into weight categories like Low,Medium,Bulk.

select distinct name, weightInGms,
case
	when weightInGms < 1000 then "low"
    when weightInGms < 5000 then "medium"
    else "bulk"
end as weight_category
from zepto_project.prod_data
order by weightInGms desc;

#8. What is the total inventory weight per category?

select Category,sum(weightInGms * availableQuantity) as category_weight
from zepto_project.prod_data
group by Category
order by category_weight desc;