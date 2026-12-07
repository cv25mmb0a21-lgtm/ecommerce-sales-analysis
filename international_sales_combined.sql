SELECT * FROM ecommerce_sales_dataset.international_sales_combined_clean;

-- don't make joins by index those are just numbers no other relation.

select * from `international_sales_combined_clean`
where `rate` is null;

-- did it for all columns to find null nothing found

create table international_salaes1 as
select *,row_number() over (partition by `date`,`month`,`customer name`,`style`,`sku`,`size`,`pieces`,`rate`)
as row_num from `international_sales_combined_clean`;

select * from international_salaes1 where row_num>1;

delete from international_salaes1 where row_num>1;

-- 12891 duplicates found and deleted AFTER VERIFYING THAT THEY ARE ACCIDENTAL MISTAKES

describe international_salaes1;

alter table international_salaes1
add column order_date Date;

UPDATE international_salaes1
SET order_date = STR_TO_DATE(TRIM(`date`), '%d-%m-%Y');

-- only converted string to date format left to analyse the table

alter table international_salaes1
drop column Date;

alter table international_salaes1
drop column row_num;

select * from international_salaes1;

select sum(order_date is null ) as missing_date,
sum(`ï»¿index` is null or `ï»¿index` ='') as missing_index,
sum(month is null or month='') as missing_month,
sum(`customer name` is null or `customer name`='') as missing_customer_name,
sum(style is null or style='') as missing_style,
sum(SKU is null or SKU='') as missing_SKU,
sum(size is null or size='') as missing_size,
sum(pieces is null or pieces='') as missing_pieces,
sum(rate is null or rate='') as missing_rate,
min(order_date) as first_date,
max(order_date) as last_date from international_salaes1;

-- 1385 missing SKU and 11178 missing size

SELECT size, SUM(pieces) AS total_pieces
FROM international_salaes1
GROUP BY size
ORDER BY total_pieces;

SELECT `customer name`,size, SUM(pieces) AS total_pieces
FROM international_salaes1
GROUP BY `customer name`,size
ORDER BY total_pieces;

SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(pieces) AS total_pieces,
    SUM(pieces * rate) AS total_rate
FROM international_salaes1
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date);

-- THIS THING IS VERY IMPORTANT OTHERWISE IT IS GOING TO COME AS SUM WHERE RIGHT PART AFTER DECIMAL IS ADDED LIKE INDEPENDENT NUMBERS

ALTER TABLE international_salaes1
MODIFY COLUMN rate DECIMAL(12,2);

UPDATE international_salaes1
SET month = DATE_FORMAT(order_date, '%b %Y');

UPDATE international_salaes1
SET size = 'UNKNOWN'
WHERE size IS NULL OR TRIM(size) = '';

SELECT COUNT(*) FROM international_salaes1
WHERE `ï»¿index` IS NULL OR TRIM(`ï»¿index`)='';

SELECT COUNT(*) FROM international_salaes1
WHERE `customer name` IS NULL OR TRIM(`customer name`)='';

SELECT COUNT(*) FROM international_salaes1
WHERE `style` IS NULL OR TRIM(`style`)='';

SELECT COUNT(*) FROM international_salaes1
WHERE `sKU` IS NULL OR TRIM(`sKU`)='';

-- 1385 NULL SKU FOUND

SELECT * FROM international_salaes1
ORDER BY `INDEX`;

UPDATE international_salaes1
SET SKU =CONCAT(STYLE,'-UNKNOWN')
WHERE SKU IS NULL OR TRIM(SKU) = '';

SELECT COUNT(*) FROM international_salaes1
WHERE PIECES IS NULL;

SELECT COUNT(*) FROM international_salaes1
WHERE RATE IS NULL;

SELECT COUNT(*) FROM international_salaes1
WHERE order_date IS NULL;

ALTER TABLE international_salaes1
RENAME COLUMN ORDER_DATE TO `DATE`;

ALTER TABLE international_salaes1
RENAME COLUMN `ï»¿index` TO `INDEX`;