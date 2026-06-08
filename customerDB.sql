select * from customer;
SELECT gender, COUNT(distinct customer_id) AS NumberOfShoppers
FROM customer
GROUP BY gender;
select gender, sum(quantity) AS TotalProductsSold 
from customer group by gender order by TotalProductsSold desc;
select gender, sum(quantity * price) AS TotalRevenue
from customer group by gender order by TotalRevenue desc;
SELECT age,
    COUNT(distinct invoice_no) AS total_invoices,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_purchase_amount
from customer group by age order by age;
select case 
        when age between 18 and 25 then '18-25'
        when age between 26 and 35 then '26-35'
        when age between 36 and 45 then '36-45'
        when age between 46 and 55 then '46-55'
        when age between 56 and 65 then '56-65'
        else '66+' end as age_category,
		SUM(quantity) AS total_revenue from customer group by age_category order by total_revenue asc;
	select gender, payment_method, COUNT(*) AS total_transactions
    from customer group by gender, payment_method order by COUNT(*) desc;
    select shopping_mall, payment_method,
    COUNT(*) AS quantity from customer group by shopping_mall, payment_method order by  shopping_mall, quantity desc;
    select category, payment_method,
    COUNT(*) AS quantity from customer group by category, payment_method order by category, quantity desc;
    select category, sum(quantity) as total_quantity from customer group by category;
    select count(*) as cash_payment from customer where payment_method = 'cash';
    select * from customer where payment_method = 'credit card';
    select gender, payment_method, COUNT(*) AS count from customer
	group by gender, payment_method;
    select payment_method, avg(age) AS avg_age from customer
    group by payment_method;
    select shopping_mall, payment_method, COUNT(*) AS count from customer
	group by shopping_mall, payment_method;
    select payment_method, COUNT(*) AS method_count,
    ROUND(COUNT(*) * 100.0 / (select COUNT(*) from customer), 2) AS percentag from customer
    group by payment_method;
    select sum(quantity) as total_product_sold from customer;
     select avg(age) as average_customer_age from customer;


   

    



