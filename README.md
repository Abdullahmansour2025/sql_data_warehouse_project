# Data Warehouse and Analytics Project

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

## 📂 Repository Structure

```text
sql_data_warehouse_project/
│
├── datasets/                           # Raw datasets used for the project (ERP and CRM)
│
├── docs/                               # Project documentation and architecture diagrams
│   ├── data_architecture.drawio        # Draw.io file shows the project's architecture
│   ├── data_architecture.png           # Visual diagram of the Medallion Architecture
│   ├── data_catalog.md                 # Catalog of Gold layer datasets, field descriptions, and metadata
│   ├── data_flow.drawio                # Draw.io file for the data flow diagram
│   ├── data_flow.png                   # End-to-end data flow visualization
│   ├── data_mart.drawio                # Draw.io file for the Gold Star Schema
│   ├── data_mart.png                   # Star Schema diagram for the Sales Data Mart
│   ├── integration_model.drawio        # Draw.io file for CRM & ERP integration logic
│   ├── integration_model.png           # Visual diagram showing source table relationships
│   └── naming_conventions.md           # Consistent naming guidelines for tables, columns, and schemas
│
├── scripts/                            # SQL scripts for ETL and transformations
│   ├── bronze/                         # Scripts for extracting and loading raw data
│   ├── silver/                         # Scripts for cleaning and transforming data
│   └── gold/                           # Scripts for creating analytical views (Star Schema)
│
├── tests/                              # Test scripts and data quality files
│   ├── quality_checks_silver.sql       # Data quality validation for the Silver layer
│   └── quality_checks_gold.sql         # Referential integrity and uniqueness checks for the Gold layer
│
├── LICENSE                             # License information for the repository
└── README.md                           # Project overview and instructions

```

## 👤 Author & Contact

**Abdullah Mansour** 
*Junior Data Analyst | SQL Server, Power BI, Excel & Python*

- **GitHub:** [@Abdullahmansour2025](https://github.com/Abdullahmansour2025)
- **Portfolio:** [Live portfolio](https://files.instinct.com/7ryrdmoc9f61-abdullah-mansour-data-analyst-portfolio)
- **LinkedIn:** [linkedin.com/in/abdullah-mansour-9607172b9](https://www.linkedin.com/in/abdullah-mansour-9607172b9/)
- **Email:** [abdullahmansour.dev@gmail.com](mailto:abdullahmansour.dev@gmail.com)
- **Location:** Giza / Cairo, Egypt
