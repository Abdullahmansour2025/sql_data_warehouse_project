# Naming Conventions

This document outlines the naming conventions used for schemas, tables, views, columns, and other database objects in the Data Warehouse project.

## Table of Contents
1. [General Principles](#general-principles)
2. [Table Naming Conventions](#table-naming-conventions)
   - [Bronze Rules](#bronze-rules)
   - [Silver Rules](#silver-rules)
   - [Gold Rules](#gold-rules)
3. [Column Naming Conventions](#column-naming-conventions)
   - [Surrogate Keys](#surrogate-keys)
   - [Technical Columns](#technical-columns)
4. [Stored Procedure Naming Conventions](#stored-procedure-naming-conventions)

---

## General Principles
* **Naming Convention:** Use `snake_case`, with lowercase letters and underscores (`_`) to separate words.
* **Language:** Use English for all names.
* **Avoid Reserved Words:** Do not use SQL reserved words as object names.

## Table Naming Conventions

### Bronze Rules
* All names must start with the source system name, and table names must match their original names without renaming.
* **Pattern:** `<sourcesystem>_<entity>`
  * `<sourcesystem>`: Name of the source system (e.g., `crm`, `erp`).
  * `<entity>`: Exact table name from the source system.
  * **Example:** `crm_cust_info` $\rightarrow$ Customer information from the CRM system.

### Silver Rules
* All names must start with the source system name, and table names must match their original names without renaming.
* **Pattern:** `<sourcesystem>_<entity>`
  * **Example:** `crm_cust_info` $\rightarrow$ Cleaned and standardized customer information from the CRM system.

### Gold Rules
* All names must use meaningful, business-aligned names for tables, starting with the category prefix.
* **Pattern:** `<category>_<entity>`
  * `<category>`: Describes the role of the table, such as `dim` (dimension) or `fact` (fact table).
  * `<entity>`: Descriptive name of the table, aligned with the business domain (e.g., `customers`, `products`, `sales`).
  * **Examples:**
    * `dim_customers` $\rightarrow$ Dimension table for customer data.
    * `fact_sales` $\rightarrow$ Fact table containing sales transactions.

## Column Naming Conventions

### Surrogate Keys
* All primary keys in dimension tables must use the suffix `_key`.
* **Pattern:** `<table_name>_key`
  * **Example:** `customer_key` $\rightarrow$ Surrogate key in the `dim_customers` table.

### Technical Columns
* All technical metadata columns must start with the prefix `dwh_`, followed by a descriptive name indicating the column's purpose.
* **Pattern:** `dwh_<column_name>`
  * **Example:** `dwh_load_date` $\rightarrow$ System-generated timestamp indicating when the record was loaded.

## Stored Procedure Naming Conventions
* All stored procedures used for loading data must follow the naming pattern:
* **Pattern:** `load_<layer>`
  * `<layer>`: Represents the layer being loaded, such as `bronze` or `silver`.
  * **Examples:**
    * `load_bronze` $\rightarrow$ Stored procedure for loading data into the Bronze layer.
    * `load_silver` $\rightarrow$ Stored procedure for loading data into the Silver layer.
