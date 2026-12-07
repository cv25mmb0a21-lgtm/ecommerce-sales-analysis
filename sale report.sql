SELECT * FROM ecommerce_sales_dataset.`sale report`;

SELECT COUNT(*)
FROM `sale report`
WHERE `sku code` IS NULL OR `sku code`='';

-- 47 NULL SKU CODE

SELECT COUNT(*)
FROM `sale report`
WHERE `Design No.` IS NULL OR `Design No.`='';

-- NO NULL DESIGN NO.

SELECT COUNT(*)
FROM `sale report`
WHERE `stock` IS NULL;

-- 0 NULL STOCK VALUES

SELECT COUNT(*)
FROM `sale report`
WHERE `Category` IS NULL OR `Category`='';

-- 9 NULL CATEGORY VALUES

SELECT COUNT(*)
FROM `sale report`
WHERE `size` IS NULL OR `size`='';

-- NO NULL SIZE values

SELECT COUNT(*)
FROM `sale report`
WHERE `color` IS NULL OR `color`='';

-- 9 NULL COLOR VALUES
-- no such change required file seems to be already clean.

select *,row_number() over(partition by `sku code` ,`design no.`, `stock` ,`category`,`size` ,`color`)
as row_num from `sale report`;

with cte as(select *,row_number() over(partition by `sku code` ,`design no.`, `stock` ,`category`,`size` ,`color`)
as row_num from `sale report`)
select * from cte where row_num>1;

create table sale_report1 like `sale report`;
insert into sale_report1 select * from  `sale report`;
select * from sale_report1;

CREATE TABLE sale_report2 AS
SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY `sku code`,
                        `design no.`,
                        `stock`,
                        `category`,
                        `size`,
                        `color`
           ORDER BY `sku code`
       ) AS row_num
FROM sale_report1;

delete from sale_report2
where row_num>1;

select * from sale_report2
where row_num>1;

alter table sale_report2
drop column row_num;

drop table sale_report1;

-- 3 duplicates found and  WHICH WERE JUST ACCIDENTAL MISTAKES TO BE PUT HERE

describe sale_report2;

-- THIS THING IS VERY IMPORTANT OTHERWISE IT IS GOING TO COME AS SUM WHERE RIGHT PART AFTER DECIMAL IS ADDED LIKE INDEPENDENT NUMBERS

ALTER TABLE sale_report2
MODIFY COLUMN STOCK INT;

-- STOCK CHANGED TO INTEGER

SELECT `DESIGN NO.`,SUM(STOCK)
from sale_report2
GROUP BY `DESIGN NO.`
ORDER BY SUM(STOCK) DESC;

SELECT Category,SUM(STOCK)
from sale_report2
GROUP BY Category
ORDER BY SUM(STOCK) DESC;

SELECT Size,SUM(STOCK)
from sale_report2
GROUP BY Size
ORDER BY SUM(STOCK) DESC;

SELECT COLOR,SUM(STOCK)
from sale_report2
GROUP BY COLOR
ORDER BY SUM(STOCK) DESC;

SELECT *
FROM sale_report2
WHERE `sku code` IS NULL OR TRIM(`sku code`) = ''
   OR stock IS NULL
   OR category IS NULL OR TRIM(category) = ''
   OR color IS NULL OR TRIM(color) = '';
   
UPDATE sale_report2
SET category = 'Unknown'
WHERE category IS NULL OR TRIM(category) = '';

UPDATE sale_report2
SET color = 'Unknown'
WHERE color IS NULL OR TRIM(color) = '';

SELECT
    SUM(`sku code` IS NULL OR TRIM(`sku code`) = '') AS missing_sku
FROM sale_report2;

SELECT
    SUM(stock) AS stock_total,
    COUNT(stock) AS rows_with_known_stock,
    COUNT(*) - COUNT(stock) AS rows_excluded_for_missing_stock
FROM sale_report2;

-- Confirm there are no missing stock values
SELECT COUNT(*) AS missing_stock
FROM sale_report2
WHERE stock IS NULL;

-- Confirm missing category and color values were labeled
SELECT
    SUM(category IS NULL OR TRIM(category) = '') AS missing_category,
    SUM(color IS NULL OR TRIM(color) = '') AS missing_color
FROM sale_report2;

-- Count rows that still have no SKU(47 FOUND) 
SELECT COUNT(*) AS missing_sku
FROM sale_report2
WHERE `sku code` IS NULL OR TRIM(`sku code`) = '';

select * from sale_report2 order by `index`; 

SELECT COUNT(*) AS missing_sku_and_design
FROM sale_report2
WHERE (`sku code` IS NULL OR TRIM(`sku code`) = '')
AND (`Design No.` IS NULL OR TRIM(`Design No.`) = '');

-- 0 FOUND missing_sku_and_design

UPDATE sale_report2
SET `sku code` = CONCAT('MISSING-SKU-', TRIM(`Design No.`))
WHERE `sku code` IS NULL OR TRIM(`sku code`) = '';

SELECT COUNT(*) AS remaining_missing_sku
FROM sale_report2
WHERE `sku code` IS NULL OR TRIM(`sku code`) = '';

SELECT `sku code`, `Design No.`, size, color
FROM sale_report2
WHERE `sku code` LIKE 'MISSING-SKU-%';