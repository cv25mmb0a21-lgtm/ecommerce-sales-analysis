# E-commerce Sales Data Cleaning and Power BI Project

An end-to-end project in which I cleaned and analyzed multiple e-commerce datasets using **Microsoft Excel, MySQL, and Power BI**. My work includes duplicate removal, missing-value repair, date and numeric conversions, derived sales and pricing fields, SQL analysis, and five interactive report pages.

## Source dataset

The source is [Unlock Profits with E-Commerce Sales Data](https://www.kaggle.com/datasets/thedevastator/unlock-profits-with-e-commerce-sales-data) by **The Devastator** on Kaggle. I have not included the raw CSV data in this repository. See [`SOURCE_AND_LICENSE.md`](SOURCE_AND_LICENSE.md) for source credit and the license reminder.

## Tools

- Microsoft Excel
- MySQL
- Microsoft Power BI
- CSV

## My work and contributions

### 1. Excel data preparation

- Reviewed and cleaned the original CSV files in Excel before loading them into MySQL.
- Exported the cleaned MySQL tables back to CSV and continued preparing the outputs in Excel for reporting.
- Added or prepared report-ready fields, including **SALES VALUE** in International Sales and sales/month fields in the exported files.
- Compared actual data records across the Excel and MySQL workflow. I treated `INDEX` as an identifier, not as a record count or a key for joining unrelated tables.

The exported CSV headers confirm these report-ready columns are present: Amazon has `order_date`, `month`, and `TOTAL SALES`; International Sales has `month` and `SALES VALUE`; May 2022 and PL March 2021 have `min_platform_amount`. The Excel workbook itself was not included in the shared project folder, so the Excel steps above are documented from my project notes rather than independently inspected cell formulas.

### 2. MySQL cleaning and problem solving

I wrote the SQL scripts in [`sql/`](sql/) to profile and clean the tables. Examples of the work documented in those scripts:

| Dataset | Cleaning or issue handled | SQL work recorded |
|---|---|---|
| Amazon Sale Report | Accidental repeated records | Identified and removed 3 exact duplicate rows using the transaction/product fields. |
| Amazon Sale Report | Missing shipment metadata | Counted missing courier status, promotion IDs, and fulfilled-by values; replaced blanks with explicit `unknown` labels for analysis. |
| Amazon Sale Report | Dates and monthly reporting | Parsed the original date into `order_date`, created a month label, and queried monthly orders, units, and amount. |
| International Sales | Accidental repeated records | Identified and removed 12,891 duplicate rows using the sales fields, not `INDEX`. |
| International Sales | Missing size and SKU | Filled missing sizes with `UNKNOWN`; created missing SKU values from the style as `STYLE-UNKNOWN`. The SQL notes 1,385 missing SKUs and 11,178 missing sizes before repair. |
| International Sales | Sales value and month | Derived sales value as **pieces × rate**; parsed the date and populated the month label. The exported CSV contains the `SALES VALUE` field. |
| May 2022 and PL March 2021 | Marketplace price comparison | Compared platform MRPs, checked duplicate/missing fields, and created **`min_platform_amount`** using the minimum across Ajio, Amazon, Flipkart, Limeroad, Myntra, Paytm, and Snapdeal MRP. |
| May 2022 and PL March 2021 | Redundant price field | Compared `Amazon FBA MRP` with `Amazon MRP` and removed the redundant FBA field where values matched. |
| Sale Report | Missing product identifiers | Found 47 missing SKU codes and no rows missing both SKU and Design No.; generated replacement SKU codes from `Design No.`. |
| Sale Report | Missing category and colour | Replaced 9 missing categories and 9 missing colours with `Unknown`; converted stock to a whole-number type. |
| Sale Report | Accidental repeated records | Identified and removed 3 duplicate rows using SKU, design, stock, category, size, and colour. |

### 3. My derived columns

These are important fields I created or prepared for analysis:

- **`SALES VALUE`** — International Sales value derived from `pieces × rate`.
- **`min_platform_amount`** — lowest listed MRP across the selected marketplaces for each product row. This is a list-price comparison, not necessarily the price a customer paid.
- **`order_date` and `month`** — parsed date and month label for time-based reporting.
- **`TOTAL SALES`** — report-ready sales field in the Amazon export.
- **SKU from Style / Design No.** — replacement identifiers for rows where the source SKU was missing.

### 4. Power BI report

I rebuilt the report from the prepared files. The five pages are shown below.

#### Page 1 — International Sales

![International Sales dashboard](screenshots/international-sales-overview.png)

#### Page 2 — Amazon Sales Overview

![Amazon Sales dashboard](screenshots/amazon-sales-overview.png)

#### Page 3 — Sale Report / Inventory

![Sale Report inventory dashboard](screenshots/inventory-sale-report.png)

#### Page 4 — PL March 2021 Pricing

![PL March 2021 pricing dashboard](screenshots/pl-march-2021-pricing.png)

#### Page 5 — May 2022 Pricing

![May 2022 pricing dashboard](screenshots/may-2022-pricing.png)

## SQL files

- [`amazon_sales_report_cleaned.sql`](sql/amazon_sales_report_cleaned.sql) — Amazon duplicate/missing checks, date conversion, month field, and analysis queries.
- [`international_sales_combined.sql`](sql/international_sales_combined.sql) — duplicate removal, missing SKU/size handling, date/month preparation, and sales-value analysis.
- [`may-2022.sql`](sql/may-2022.sql) — marketplace MRP comparisons and `min_platform_amount`.
- [`P L March 2021.sql`](sql/P%20L%20March%202021.sql) — TP1/TP2 checks, marketplace MRP comparisons, and `min_platform_amount`.
- [`sale report.sql`](sql/sale%20report.sql) — stock checks, duplicate removal, missing category/colour handling, and SKU repair.

## Validation notes

- I re-uploaded the records and rebuilt the Power BI report after resolving the earlier import/export issue.
- Row totals refer to actual data records; `INDEX` is not used to infer row counts.
- Duplicate rules are based on the fields that define a repeated business record in each table. A repeated order ID by itself is not automatically a duplicate because an order can contain multiple products.
- The SQL files are the working scripts from my project; table names may need adjustment if another person recreates the schema.

## Privacy and reuse

This repository contains SQL scripts and aggregated report screenshots, not the source CSV rows or editable PBIX. The International Sales screenshot shows an unselected customer-name slicer; it does not display a customer name. Check the Kaggle dataset's current license before redistributing any source or transformed data. Do not add customer/order-level records, credentials, or private account details.
