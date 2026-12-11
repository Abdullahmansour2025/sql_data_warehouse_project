# Data Warehouse and Analytics Project

> Built following Data with Baraa's SQL Data Warehouse course, with added data catalog, naming conventions, data quality checks, an EDA layer and a Power BI dashboard.
> 
Welcome to the **Data Warehouse and Analytics Project** repository!  
This project demonstrates a comprehensive data warehousing and analytics solution, from building a modern data warehouse using the **Medallion Architecture** to generating actionable business insights. Designed as a portfolio project, it highlights industry best practices in data engineering and analytics.

---

## 🏗️ Data Architecture

The data architecture for this project follows the **Medallion Architecture** with **Bronze**, **Silver**, and **Gold** layers:

![Data Architecture](docs/data_architecture.png)

1. **Bronze Layer:** Stores raw data as-is from the source systems. Data is ingested from CSV files (CRM and ERP systems) into a SQL Server database using batch `BULK INSERT` stored procedures.
2. **Silver Layer:** This layer includes data cleansing, standardization, and normalization processes to prepare data for analysis and enforce data quality.
3. **Gold Layer:** Houses business-ready data modeled into a **Star Schema** required for reporting and analytics.

---

## 📖 Project Overview

This project involves:
- **Data Architecture:** Designing a Modern Data Warehouse using Medallion Architecture (`Bronze`, `Silver`, and `Gold` layers).
- **ETL Pipelines:** Extracting, transforming, and loading data from source systems into the warehouse using T-SQL stored procedures.
- **Data Modeling:** Developing fact and dimension tables optimized for analytical queries.
- **Data Quality & Testing:** Validating data accuracy, uniqueness, standardization, and referential integrity across layers.

---

## 🛠️ Tools & Technologies

- **Database:** SQL Server Express & SQL Server Management Studio (SSMS)
- **Language:** T-SQL (DDL, DML, Stored Procedures, Window Functions, CTEs)
- **Modeling & Documentation:** Draw.io, Markdown
- **Version Control:** Git & GitHub

---

## 🚀 Project Requirements

### Building the Data Warehouse (Data Engineering)
#### Objective
Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.

#### Specifications
- **Data Sources:** Import data from two source systems (**ERP** and **CRM**) provided as CSV files.
- **Data Quality:** Cleanse and resolve data quality issues prior to analysis.
- **Integration:** Combine both sources into a single, user-friendly data model designed for analytical queries.
- **Scope:** Focus on the latest dataset only; historization of data is not required (`prd_end_dt IS NULL`).
- **Documentation:** Provide clear documentation of the data model to support both business stakeholders and analytics teams.

---

## 🌟 Star Schema (Gold Layer Data Mart)

The Gold layer is structured as a **Star Schema** centered around `gold.fact_sales` connected to `gold.dim_customers` and `gold.dim_products`:

![Sales Data Mart Star Schema](docs/data_mart.png)

---
## EDA

13 exploratory analysis scripts on top of the Gold layer, in `eda/` — exploration, magnitude, ranking, time trends, cumulative, performance, part-to-whole, segmentation, and customer/product reports.

## Repository structure

```
sql_data_warehouse_project/
├── datasets/ # source CSV files
├── docs/ # diagrams, data catalog, naming conventions
├── eda/ # 13 exploratory analysis scripts on the Gold layer
├── scripts/
│ ├── 01-init_database.sql
│ ├── bronze/ # DDL and load procedure
│ ├── Silver/ # DDL and transformation procedure
│ └── Gold/ # DDL and reporting views
├── tests/ # data quality checks for silver and gold
├── LICENSE
└── README.md
```

## Architecture

![Data architecture](docs/data_architecture.png)

## Data flow

![Data flow](docs/data_flow.png)

## Integration model

![Data integration model](docs/data_integration.png)

## Data mart

![Data mart](docs/data_mart.png)

```

## 👤 Author & Contact

**Abdullah Mansour** 
*Junior Data Analyst | SQL Server, Power BI, Excel & Python*

- **GitHub:** [@Abdullahmansour2025](https://github.com/Abdullahmansour2025)
- **Portfolio:** [Live portfolio](https://files.instinct.com/7ryrdmoc9f61-abdullah-mansour-data-analyst-portfolio)
- **LinkedIn:** [linkedin.com/in/abdullah-mansour-9607172b9](https://www.linkedin.com/in/abdullah-mansour-9607172b9/)
- **Email:** [abdullahmansour.dev@gmail.com](mailto:abdullahmansour.dev@gmail.com)
- **Location:** Giza / Cairo, Egypt
