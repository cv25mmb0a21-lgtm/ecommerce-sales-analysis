SELECT * FROM ecommerce_sales_dataset.`p  l march 2021`;
SELECT * from `p  l march 2021`
where `final mrp old`!=`mrp old`;

SELECT * from `p  l march 2021`
where `Ajio MRP`!=`amazon mrp`;

SELECT * from `p  l march 2021`
where `amazon mrp` != `Amazon FBA MRP`;

alter table `p  l march 2021` drop `Amazon FBA MRP` ;

SELECT * from `p  l march 2021`
where `Ajio MRP`!=`Flipkart MRP`;

SELECT * from `p  l march 2021`
where `Ajio MRP`!=`Limeroad MRP`;

SELECT * from `p  l march 2021`
where `Ajio MRP`!=`myntra MRP`;

SELECT * from `p  l march 2021`
where `Ajio MRP`!=`snapdeal MRP`;

SELECT * from `p  l march 2021`
where `Ajio MRP`!=`Flipkart MRP`;

SELECT * from `p  l march 2021`
where `amazon MRP`!=`Flipkart MRP`;

SELECT * from `p  l march 2021`
where `amazon MRP`!=`limeroad MRP`;

SELECT * from `p  l march 2021`
where `amazon MRP`!=`myntra MRP`;

SELECT * from `p  l march 2021`
where `amazon MRP`!=`paytm MRP`;

SELECT * from `p  l march 2021`
where `amazon MRP`!=`snapdeal MRP`;

SELECT * from `p  l march 2021`
where `Flipkart MRP`!=`Limeroad MRP`;

SELECT * from `p  l march 2021`
where `Flipkart MRP`!=`myntra MRP`;

SELECT * from `p  l march 2021`
where `Flipkart MRP`!=`paytm MRP`;

SELECT * from `p  l march 2021`
where `Flipkart MRP`!=`snapdeal MRP`;

SELECT * from `p  l march 2021`
where `Limeroad MRP`!=`myntra mrp`;

SELECT * from `p  l march 2021`
where `paytm MRP`!=`myntra mrp`;

SELECT * from `p  l march 2021`
where `Snapdeal MRP`!=`myntra mrp`;

SELECT * from `p  l march 2021`
where `Snapdeal MRP`!=`paytm mrp`;

SELECT * from `p  l march 2021`
where `Final MRP Old`!=`Amazon MRP`;

-- checked all the prices together and found that amazon mrp and amazon fba mrp are same so drop column amazon fba mrp

create table pl_march_2021_1
as select * ,row_number() over (partition by `sku`,`style id`,`catalog`,`category`,`weight`,`tp 1`, `tp 2`,`mrp old` ,`final mrp old`,
`ajio mrp`, `amazon mrp`,`flipkart mrp`,`limeroad mrp`,`myntra mrp`,`paytm mrp`,`snapdeal mrp`)
as row_num from `p  l march 2021`;

select * from pl_march_2021_1
where row_num>1;

-- no duplicates found 

describe pl_march_2021_1;

alter table pl_march_2021_1
drop column row_num;

select * from pl_march_2021_1
where `Final MRP Old` != least(`ajio mrp`, `amazon mrp`,`flipkart mrp`,`limeroad mrp`,`myntra mrp`,`paytm mrp`,`snapdeal mrp`);

select * from pl_march_2021_1
where `Final MRP Old`> `MRP Old`;

alter table pl_march_2021_1
add column min_platform_amount int;

update pl_march_2021_1
set min_platform_amount= least(`ajio mrp`, `amazon mrp`,`flipkart mrp`,`limeroad mrp`,`myntra mrp`,`paytm mrp`,`snapdeal mrp`);

select `Style Id`,sum(min_platform_amount)
from pl_march_2021_1
group by `Style Id`
order by sum(min_platform_amount);

select Catalog,Category,sum(min_platform_amount) as total_platform_price,count(*)
from pl_march_2021_1
group by Catalog,Category
order by total_platform_price;

select * from pl_march_2021_1
where `tp 1`<`tp 2`;

-- TP 1> TP 2 ALWAYS

SELECT `tp 2`, CAST(`tp 2` AS DECIMAL(12,2)) AS checked_value
FROM pl_march_2021_1
LIMIT 20;
 
-- THIS THING IS VERY IMPORTANT OTHERWISE IT IS GOING TO COME AS SUM WHERE RIGHT PART AFTER DECIMAL IS ADDED LIKE INDEPENDENT NUMBERS
-- tp1 is trasfer price 1 and tp2 is transfer price 2

ALTER TABLE pl_march_2021_1
MODIFY COLUMN `tp 2` DECIMAL(12,2);

SELECT Catalog, Category, SUM(`tp 2`) AS total_tp2, COUNT(*) AS row_count
FROM pl_march_2021_1
GROUP BY Catalog, Category
ORDER BY total_tp2;

select * from pl_march_2021_1 order by `index`;

SELECT COUNT(*) AS missing_Style_Id FROM pl_march_2021_1
WHERE `Style Id` IS NULL OR TRIM(`Style Id`)='';

-- 0 MISSING STYLE IDS

SELECT COUNT(*) AS missing_sku_count FROM pl_march_2021_1
WHERE SKU IS NULL OR TRIM(SKU)='';

-- 0 MISSING sku

SELECT COUNT(*) AS missing_Catalog FROM pl_march_2021_1
WHERE Catalog IS NULL OR TRIM(Catalog)='';

-- 0 MISSING Catalog

SELECT COUNT(*) AS missing_Category FROM pl_march_2021_1
WHERE Category IS NULL OR TRIM(Category)='';

-- 0 MISSING Catagory

SELECT COUNT(*) AS MISSING_Weight FROM pl_march_2021_1
WHERE `Weight` IS NULL ;

-- 0 MISSING weight

SELECT COUNT(*) AS MISSING_TP FROM pl_march_2021_1
WHERE `TP 1` IS NULL ;

-- 0 MISSING tp

SELECT COUNT(*) AS MISSING_TP FROM pl_march_2021_1
WHERE `TP 2` IS NULL ;

-- 0 MISSING tp

SELECT COUNT(*) AS MISSING_MRP_Old FROM pl_march_2021_1
WHERE `MRP Old` IS NULL ;

-- 0 MISSING MRP Old

SELECT COUNT(*) AS MISSING_Final_MRP_Old FROM pl_march_2021_1
WHERE `Final MRP Old` IS NULL ;

-- 0 MISSING Final MRP Old

SELECT COUNT(*) AS MISSING_Ajio_MRP FROM pl_march_2021_1
WHERE `Ajio MRP` IS NULL ;

-- 0 MISSING  Ajio MRP

SELECT COUNT(*) AS MISSING_Amazon_MRP FROM pl_march_2021_1
WHERE `Amazon MRP` IS NULL ;

-- 0 MISSING Amazon MRP

SELECT COUNT(*) AS MISSING_Flipkart_MRP FROM pl_march_2021_1
WHERE `Flipkart MRP` IS NULL ;

-- 0 MISSING Flipkart MRP

SELECT COUNT(*) AS MISSING_Limeroad_MRP FROM pl_march_2021_1
WHERE `Limeroad MRP` IS NULL ;

-- 0 MISSING Limeroad MRP

SELECT COUNT(*) AS MISSING_Myntra_MRP FROM pl_march_2021_1
WHERE `Myntra MRP` IS NULL ;

-- 0 MISSING Myntra MRP

SELECT COUNT(*) AS MISSING_Paytm_MRP FROM pl_march_2021_1
WHERE `Paytm MRP` IS NULL ;

-- 0 MISSING paytm MRP

SELECT COUNT(*) AS MISSING_Snapdeal_MRP FROM pl_march_2021_1
WHERE `Snapdeal MRP` IS NULL ;

-- 0 MISSING min_platform_amount

SELECT COUNT(*) AS MISSING_min_platform_amount FROM pl_march_2021_1
WHERE `min_platform_amount` IS NULL ;

-- 0 MISSING min_platform_amount


