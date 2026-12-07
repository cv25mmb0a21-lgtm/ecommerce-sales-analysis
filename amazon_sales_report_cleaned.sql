SELECT * FROM ecommerce_sales_dataset.amazon_sale_report_cleaned;

create table amazon_sale_report_cleaned01 as
select *,row_number() over (partition by `ï»¿Order ID`,`status`,`fulfilment`,`sales channel`,`ship-service-level`,`style` ,`sku`,`category`,
`size`,`asin`,`courier status`,`qty`,`currency`,`amount`,`ship-city`,`ship-state`,`ship-postal-code`,`ship-country`,`promotion-ids`, `b2b`,
`fulfilled-by`,`date`)
as row_num from amazon_sale_report_cleaned;

select * from amazon_sale_report_cleaned01
where row_num>1;

delete from amazon_sale_report_cleaned01
where row_num>1;

-- 3 duplicates found and deleted WHICH WERE ACCIDENTAL TO BE PUT 

select count(*) from amazon_sale_report_cleaned01;

describe amazon_sale_report_cleaned01;

SELECT * FROM amazon_sale_report_cleaned01 
limit 10;

select 
      sum(`ï»¿Order ID` is null or trim(`ï»¿Order ID`)=' ') as blank_order_ids,
      sum(`sku` is null or trim(`sku`)=' ') as blank_skus,
      sum(`amount` is null or trim(`amount`)=' ') as blank_amounts
      from amazon_sale_report_cleaned01 ;
      
-- all 3 found have no nulls or blank values      

select status, count(*) as row_count
from amazon_sale_report_cleaned01
group by status
order by row_count;

select `ï»¿Order ID` ,`sku`, count(*) as row_count
from amazon_sale_report_cleaned01
group by `ï»¿Order ID` ,`sku`
order by row_count desc;

-- NO duplicate (order id,SKU) found

select `ï»¿Order ID` , count(*) as row_count
from amazon_sale_report_cleaned01
group by `ï»¿Order ID` 
order by row_count desc;

-- SEVERAL duplicate order id found

select 
str_to_date(`date`,'%d-%m-%Y') as order_date,
CAST(Qty AS UNSIGNED) AS quantity,
CAST(Amount AS DECIMAL(10,2)) AS amount
from amazon_sale_report_cleaned01;

SELECT
    DATE_FORMAT(date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT `ï»¿Order ID`) AS orders,
    SUM(qty) AS units,
    SUM(amount) AS line_amount
FROM amazon_sale_report_cleaned01
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date);

SELECT `Date`
FROM amazon_sale_report_cleaned01
LIMIT 10;

SELECT `Date`,str_to_date(Date,'%d-%m-%Y')
FROM amazon_sale_report_cleaned01
LIMIT 10;

ALTER TABLE amazon_sale_report_cleaned01
add COLUMN order_date Date;

UPDATE amazon_sale_report_cleaned01
SET order_date = STR_TO_DATE(TRIM(`Date`), '%d-%m-%Y');

SELECT `Date`, order_date
FROM amazon_sale_report_cleaned01
LIMIT 10;

select YEAR(order_date), MONTH(order_date),
sum(Qty) as total_units
from  amazon_sale_report_cleaned01
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date);

alter table amazon_sale_report_cleaned01
drop column row_num; 

select count(*) as total_rows,
sum(`ï»¿Order ID` is null or `ï»¿Order ID` ='') as missing_Order_ID,
sum(`Status` is null or `Status`='') as missing_status,
sum(`Fulfilment` is null or `Fulfilment`='') as missing_Fulfilment,
sum(`Sales Channel` is null or `Sales Channel`='') as missing_Sales_Channel,
sum(`ship-service-level` is null or `ship-service-level`='') as missing_ship_service_level,
sum(`style` is null or `style`='') as missing_style,
sum(`SKU` is null or `SKU`='') as missing_SKU,
sum(`size` is null or `size`='') as missing_size,
sum(`Category` is null or `Category`='') as missing_Category,
sum(`ASIN` is null or `ASIN`='') as missing_ASIN,
sum(`Courier Status` is null or `Courier Status`='') as missing_Courier_Status,
sum(`Qty` is null ) as missing_qty,
sum(`currency` is null or `currency`='') as missing_currency,
sum(`Amount` is null) as missing_amount,
sum(`ship-city` is null or `ship-city`='') as missing_ship_city,
sum(`ship-state` is null or `ship-state`='') as missing_ship_state,
sum(`ship-postal-code` is null) as missing_ship_postal_code,
sum(`ship-country` is null or `ship-country`='') as missing_ship_country,
sum(`promotion-ids` is null or `promotion-ids`='') as missing_promotion_ids,
sum(`B2B` is null or `B2B`='') as missing_B2B,
sum(`fulfilled-by` is null or `fulfilled-by`='') as missing_fulfilled_by,
sum(order_date is null) as missing_date ,
min(order_date ) as first_date,
max(order_date ) as last_date
from  amazon_sale_report_cleaned01;

-- 5133 missing courier_status,41691 missing promotion_ids and 83618 missing fulfilled_by

SELECT
    order_date,
    DATE_FORMAT(order_date, '%M-%Y') AS month
FROM amazon_sale_report_cleaned01
LIMIT 20;

SELECT
    order_date,
    DATE_FORMAT(order_date, '%b %Y') AS month
FROM amazon_sale_report_cleaned01
LIMIT 20;

alter table amazon_sale_report_cleaned01
add column month text; 

UPDATE amazon_sale_report_cleaned01
SET month=DATE_FORMAT(order_date, '%b %Y'); 

-- THIS THING IS VERY IMPORTANT OTHERWISE IT IS GOING TO COME AS SUM WHERE RIGHT PART AFTER DECIMAL IS ADDED LIKE INDEPENDENT NUMBERS

ALTER TABLE amazon_sale_report_cleaned01
MODIFY COLUMN AMOUNT DECIMAL(12,2); 

select YEAR(order_date),month(order_date), sum(qty) as total_pieces,sum(AMOUNT) as total_amount
from amazon_sale_report_cleaned01
group by YEAR(order_date),month(order_date)
order by total_amount,total_pieces desc;

select `ship-state`,`ship-city`, sum(qty) as total_pieces,sum(AMOUNT) as total_amount
from amazon_sale_report_cleaned01
group by `ship-state`,`ship-city`
order by `ship-state`;

SELECT * FROM amazon_sale_report_cleaned01 order by `ï»¿Order ID`;

SELECT distinct Fulfilment,`ship-service-level` FROM amazon_sale_report_cleaned01 ;

SELECT * FROM amazon_sale_report_cleaned01 
where `promotion-ids` is null or trim(`promotion-ids`)='';

update  amazon_sale_report_cleaned01 
set  `promotion-ids`='unknown_promotion_id'
where `promotion-ids` is null or trim(`promotion-ids`)='';

update  amazon_sale_report_cleaned01 
set  `Courier Status`='unknown_Courier_Status'
where `Courier Status` is null or trim(`Courier Status`)='';

update  amazon_sale_report_cleaned01 
set  `fulfilled-by`='unknown_source'
where `fulfilled-by` is null or trim(`fulfilled-by`)='';
