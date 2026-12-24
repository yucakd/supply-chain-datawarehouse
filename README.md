# Supply Chain Data Warehouse

An end-to-end Supply Chain Data Warehouse built with SQL Server using the Medallion Architecture (Bronze → Silver → Gold).

This project transforms raw supply chain data into a structured dimensional model, enabling business intelligence, operational analysis, and reporting.

---

## Project Overview

This project uses the DataCo Smart Supply Chain dataset to build a structured data warehouse for supply chain analytics.

### Project Objectives

- Raw data ingestion
- Data cleaning and standardization
- Data transformation
- Dimensional modeling
- Star schema implementation
- Data quality validation
- Business intelligence readiness

---

## Data Architecture

The data warehouse follows the Medallion Architecture, consisting of three layers.

![Data Architecture](docs/01_data_architecture.png)

| Layer | Object Type | Purpose |
|-------|-------------|---------|
| Bronze | Tables | Raw data ingestion |
| Silver | Tables | Data cleaning and transformation |
| Gold | Views | Dimensional modeling and reporting |

### Bronze Layer

The Bronze layer stores raw data from the source dataset.

- Raw CSV data ingestion
- Initial table creation
- Data loading using `BULK INSERT`
- Preservation of original source data

### Silver Layer

The Silver layer focuses on cleaning and transforming raw data.

- Data type conversion
- Data cleaning
- Country name standardization
- Column renaming
- Data quality validation

### Gold Layer

The Gold layer provides business-ready data for analytical and reporting purposes.

- Fact and dimension views
- Star schema implementation
- Business-friendly column naming
- Analytical data preparation
- Business intelligence integration

---

## Data Flow

The data pipeline follows a layered transformation process, from raw source data to analytical datasets.

![Data Flow](docs/02_data_flow.png)

---

## Data Model

The Gold layer is designed using a star schema to support efficient analytical queries and business intelligence reporting.

![Data Model](docs/03_data_model.png)

The model separates transactional data from descriptive business attributes.

### Fact Table

- `gold.fact_order_items`

### Dimension Tables

- `gold.dim_customer`
- `gold.dim_date`

The fact table represents individual order items, while dimension tables provide descriptive attributes for analytical reporting.

---

## Source Dataset

**Dataset:** DataCo Smart Supply Chain for Big Data Analysis

The dataset contains supply chain transactions, customer information, product details, order information, shipping methods, and delivery performance.

### Business Areas

- Sales and profitability
- Customer behavior
- Product performance
- Order management
- Shipping performance
- Delivery delays
- Geographic distribution

---

## Data Transformations

### Bronze → Silver

- Data type conversion
- Country name standardization
- Data cleaning and normalization
- Column naming standardization
- Data quality checks

### Silver → Gold

- Dimensional modeling
- Fact and dimension view creation
- Business-oriented data transformation
- Analytical measures preparation
- Star schema implementation

---

## Data Quality

Data quality checks are performed throughout the warehouse development process to ensure data accuracy and consistency.

The validation process includes:

- Row count reconciliation
- Null value checks
- Duplicate record checks
- Primary key uniqueness
- Referential integrity
- Data type validation
- Source-to-target consistency

---

## Repository Structure

```text
supply-chain-datawarehouse/
│
├── datasets/
│
├── docs/
│   ├── 01_data_architecture.png
│   ├── 02_data_flow.png
│   └── 03_data_model.png
│
├── scripts/
│
├── LICENSE
└── README.md
```

---

## How to Run

### Requirements

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)

### Execution Order

1. Download the source dataset.
2. Create the `SupplyChainWarehouse` database.
3. Execute the Bronze layer scripts.
4. Execute the Silver layer scripts.
5. Execute the Gold layer scripts.
6. Run the data quality checks.

Update the CSV file paths before executing the data loading scripts.

---

## Technologies Used

- Microsoft SQL Server
- T-SQL
- SQL Server Management Studio (SSMS)
- Medallion Architecture
- Star Schema
- Data Warehouse
- draw.io

---

## License

This project is licensed under the MIT License.

The source dataset is subject to its original licensing terms.

---

## Connect with Me

- [LinkedIn](https://www.linkedin.com/in/doğukan-yucak-618313434/)
- [GitHub](https://github.com/yucakd)
