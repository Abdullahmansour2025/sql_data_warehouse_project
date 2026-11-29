# Data Dictionary for Gold Layer

## Overview
The **Gold Layer** represents the business-level data representation structured as a **Star Schema** for analytics and reporting. It consists of two dimension tables (`dim_customers` and `dim_products`) and one central fact table (`fact_sales`).

---

### 1. `gold.dim_customers`
* **Purpose:** Stores customer details enriched with demographic and geographic data integrated from CRM and ERP systems.
* **Grain:** One unique row per customer.

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `Customer_Key` | `BIGINT` | Surrogate key uniquely identifying each customer record in the dimension table. |
| `Customer_id` | `INT` | Unique numerical identifier assigned to each customer in the source CRM system. |
| `Customer_Number` | `NVARCHAR` | Alphanumeric identifier representing the customer code used for cross-system tracking. |
| `First_name` | `NVARCHAR` | The customer's first name as recorded in the CRM system. |
| `Last_name` | `NVARCHAR` | The customer's last name or family name. |
| `Country` | `NVARCHAR` | The standardized country of residence for the customer (e.g., `United States`, `Germany`, `Australia`). |
| `Marital_status` | `NVARCHAR` | The marital status of the customer (e.g., `Married`, `Single`, `n/a`). |
| `Gender` | `NVARCHAR` | The standardized gender of the customer (e.g., `Male`, `Female`, `n/a`). |
| `Birthdate` | `DATE` | The date of birth of the customer, formatted as `YYYY-MM-DD`. |
| `Create_date` | `DATE` | The date when the customer account was initially created in the CRM system. |

---

### 2. `gold.dim_products`
* **Purpose:** Provides descriptive information about current active products and their category hierarchies.
* **Grain:** One unique row per active product (`prd_end_dt IS NULL`).

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `Product_Key` | `BIGINT` | Surrogate key uniquely identifying each product record in the dimension table. |
| `Product_Id` | `INT` | Unique sequential identifier assigned to the product in the source CRM system. |
| `Product_Number` | `NVARCHAR` | Structured alphanumeric product code used to link products with sales transactions. |
| `Product_Name` | `NVARCHAR` | Descriptive name of the product, including model, color, and size specifications. |
| `Category_Id` | `NVARCHAR` | Unique identifier linking the product to its high-level category classification. |
| `Category` | `NVARCHAR` | The broader business classification of the product (e.g., `Bikes`, `Components`, `Accessories`, `Clothing`). |
| `Subcategory` | `NVARCHAR` | A more detailed classification of the product within its main category (e.g., `Road Bikes`, `Helmets`). |
| `Maintenance` | `NVARCHAR` | Indicates whether the product requires periodic maintenance (`Yes` or `No`). |
| `Cost` | `INT` | The base manufacturing or purchasing cost of the product in whole currency units. |
| `Product_Line` | `NVARCHAR` | The standardized product line or series (e.g., `Road`, `Mountain`, `Touring`, `Other Sales`). |
| `Start_Date` | `DATE` | The effective date when the current version of the product became active for sale. |

---

### 3. `gold.fact_sales`
* **Purpose:** Stores transactional sales records, dates, and financial metrics for analytical reporting and business intelligence.
* **Grain:** One row per product line item within a sales order.

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `order_number` | `NVARCHAR` | Unique alphanumeric identifier for each sales order transaction. |
| `Product_Key` | `BIGINT` | Foreign key linking the transaction to the surrogate key in `gold.dim_products`. |
| `Customer_Key` | `BIGINT` | Foreign key linking the transaction to the surrogate key in `gold.dim_customers`. |
| `order_date` | `DATE` | The date when the customer placed the sales order. |
| `shipping_date` | `DATE` | The date when the ordered product was shipped to the customer. |
| `due_Date` | `DATE` | The payment due date associated with the sales order. |
| `sales_Amount` | `INT` | Total monetary value of the line item (`quantity * price`) in whole currency units. |
| `quantity` | `INT` | The number of units of the product purchased in the order line item. |
| `price` | `INT` | The unit selling price of the product at the time of the transaction. |
