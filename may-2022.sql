SELECT * FROM ecommerce_sales_dataset.`may-2022`
order by `index`;

select * from `may-2022`
where `Amazon FBA MRP`!=`Amazon MRP`;

alter table `may-2022`
drop column `Amazon FBA MRP`;

SELECT * FROM `may-2022`
WHERE `final mrp old` != `mrp old`;

SELECT * FROM `may-2022`
WHERE `Ajio MRP` != `amazon mrp`;

SELECT * FROM `may-2022`
WHERE `Ajio MRP` != `Flipkart MRP`;

SELECT * FROM `may-2022`
WHERE `Ajio MRP` != `Limeroad MRP`;

SELECT * FROM `may-2022`
WHERE `Ajio MRP` != `myntra MRP`;

SELECT * FROM `may-2022`
WHERE `Ajio MRP` != `snapdeal MRP`;

SELECT * FROM `may-2022`
WHERE `amazon MRP` != `Flipkart MRP`;

SELECT * FROM `may-2022`
WHERE `amazon MRP` != `limeroad MRP`;

SELECT * FROM `may-2022`
WHERE `amazon MRP` != `myntra MRP`;

SELECT * FROM `may-2022`
WHERE `amazon MRP` != `paytm MRP`;

SELECT * FROM `may-2022`
WHERE `amazon MRP` != `snapdeal MRP`;

SELECT * FROM `may-2022`
WHERE `Flipkart MRP` != `Limeroad MRP`;

SELECT * FROM `may-2022`
WHERE `Flipkart MRP` != `myntra MRP`;

SELECT * FROM `may-2022`
WHERE `Flipkart MRP` != `paytm MRP`;

SELECT * FROM `may-2022`
WHERE `Flipkart MRP` != `snapdeal MRP`;

SELECT * FROM `may-2022`
WHERE `Limeroad MRP` != `myntra mrp`;

SELECT * FROM `may-2022`
WHERE `paytm MRP` != `myntra mrp`;

SELECT * FROM `may-2022`
WHERE `Snapdeal MRP` != `myntra mrp`;

SELECT * FROM `may-2022`
WHERE `Snapdeal MRP` != `paytm mrp`;

SELECT * FROM `may-2022`

-- checked all the prices together and found that amazon mrp and amazon fba mrp are same so drop column amazon fba mrp

WHERE `Final MRP Old` != `Amazon MRP`;

create table may_2022_1 as
select * , row_number() over (partition by `sku`,`style id`,`catalog`,`category`,`weight`,`tp`,`mrp old` ,`final mrp old`,
`ajio mrp`, `amazon mrp`,`flipkart mrp`,`limeroad mrp`,`myntra mrp`,`paytm mrp`,`snapdeal mrp`)
as  row_num from `may-2022`;

-- no duplicates found

alter table may_2022_1
drop column row_num;

select * from may_2022_1
where `Final MRP Old` != least(`ajio mrp`, `amazon mrp`,`flipkart mrp`,`limeroad mrp`,`myntra mrp`,`paytm mrp`,`snapdeal mrp`);

select * from may_2022_1
where `Final MRP Old`> `MRP Old`;

alter table may_2022_1
add column min_platform_amount int;

update may_2022_1
set min_platform_amount= least(`ajio mrp`, `amazon mrp`,`flipkart mrp`,`limeroad mrp`,`myntra mrp`,`paytm mrp`,`snapdeal mrp`);

SELECT Catalog, Category, SUM(tp) AS total_tp, COUNT(*) AS row_count
FROM may_2022_1
GROUP BY Catalog, Category
ORDER BY total_tp;

select `Style Id`,sum(min_platform_amount)
from may_2022_1
group by `Style Id`
order by sum(min_platform_amount);

select Catalog,Category,sum(min_platform_amount),count(*)
from may_2022_1
group by Catalog,Category
order by sum(min_platform_amount);

SELECT COUNT(*) AS missing_Style_Id FROM may_2022_1
WHERE `Style Id` IS NULL OR TRIM(`Style Id`)='';

-- 0 MISSING STYLE IDS

SELECT COUNT(*) AS missing_sku_count FROM may_2022_1
WHERE SKU IS NULL OR TRIM(SKU)='';

-- 0 MISSING sku

SELECT COUNT(*) AS missing_Catalog FROM may_2022_1
WHERE Catalog IS NULL OR TRIM(Catalog)='';

-- 0 MISSING Catalog

SELECT COUNT(*) AS missing_Category FROM may_2022_1
WHERE Category IS NULL OR TRIM(Category)='';

-- 0 MISSING Catagory

SELECT COUNT(*) AS MISSING_Weight FROM may_2022_1
WHERE `Weight` IS NULL ;

-- 0 MISSING weight

SELECT COUNT(*) AS MISSING_TP FROM may_2022_1
WHERE `TP` IS NULL ;

-- 0 MISSING tp

SELECT COUNT(*) AS MISSING_MRP_Old FROM may_2022_1
WHERE `MRP Old` IS NULL ;

-- 0 MISSING MRP Old

SELECT COUNT(*) AS MISSING_Final_MRP_Old FROM may_2022_1
WHERE `Final MRP Old` IS NULL ;

-- 0 MISSING Final MRP Old

SELECT COUNT(*) AS MISSING_Ajio_MRP FROM may_2022_1
WHERE `Ajio MRP` IS NULL ;

-- 0 MISSING  Ajio MRP

SELECT COUNT(*) AS MISSING_Amazon_MRP FROM may_2022_1
WHERE `Amazon MRP` IS NULL ;

-- 0 MISSING Amazon MRP

SELECT COUNT(*) AS MISSING_Flipkart_MRP FROM may_2022_1
WHERE `Flipkart MRP` IS NULL ;

-- 0 MISSING Flipkart MRP

SELECT COUNT(*) AS MISSING_Limeroad_MRP FROM may_2022_1
WHERE `Limeroad MRP` IS NULL ;

-- 0 MISSING Limeroad MRP

SELECT COUNT(*) AS MISSING_Myntra_MRP FROM may_2022_1
WHERE `Myntra MRP` IS NULL ;

-- 0 MISSING Myntra MRP

SELECT COUNT(*) AS MISSING_Paytm_MRP FROM may_2022_1
WHERE `Paytm MRP` IS NULL ;

-- 0 MISSING paytm MRP

SELECT COUNT(*) AS MISSING_Snapdeal_MRP FROM may_2022_1
WHERE `Snapdeal MRP` IS NULL ;

-- 0 MISSING min_platform_amount

SELECT COUNT(*) AS MISSING_min_platform_amount FROM may_2022_1
WHERE `min_platform_amount` IS NULL ;

-- 0 MISSING min_platform_amount

select * from may_2022_1
order by `index`;

describe may_2022_1;

SELECT *
FROM may_2022_1
WHERE `index` IS NULL OR TRIM(`index`) = '';

UPDATE may_2022_1
SET `index` = NULL
WHERE TRIM(`index`) = '';

ALTER TABLE may_2022_1
MODIFY COLUMN `index` INT;