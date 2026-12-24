# Supply Chain Data Warehouse

An end-to-end Supply Chain Data Warehouse built with SQL Server using the Medallion Architecture (Bronze → Silver → Gold).

The project transforms raw supply chain data into a structured dimensional model, enabling business intelligence, operational analysis, and Power BI reporting.

---

## Project Overview

This project uses the DataCo Smart Supply Chain dataset to build a scalable data warehouse.

The main objectives are:

- Raw data ingestion
- Data cleaning and standardization
- Data transformation
- Dimensional modeling
- Star schema implementation
- Data quality validation
- Business intelligence readiness

---

## Architecture

The data warehouse follows the Medallion Architecture, consisting of three layers.

| Layer | Object Type | Purpose |
|-------|-------------|---------|
| Bronze | Tables | Raw data ingestion |
| Silver | Tables | Data cleaning and transformation |
| Gold | Views | Dimensional modeling and reporting |

### Bronze Layer

- Raw CSV data ingestion using `BULK INSERT`
- Initial table creation
- Full data loading
- Preservation of original source data

### Silver Layer

- Data cleaning
- Data type conversion
- Data standardization
- Column renaming
- Handling missing values
- Data quality validation

### Gold Layer

- Fact and dimension views
- Star schema implementation
- Business-friendly column naming
- Analytical data preparation
- Power BI integration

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

## Data Model (Gold Layer)

The Gold layer is designed using a star schema to support efficient analytical queries and business intelligence reporting.

### Fact Table

- `gold.fact_order_items`

### Dimension Tables

- `gold.dim_customer`
- `gold.dim_date`

The fact table represents individual order items, while dimension tables provide descriptive business attributes.

---

## Transformations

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

Data quality checks are performed throughout the warehouse development process.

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
├── datasets/        # Source CSV files
├── docs/            # Architecture and data model diagrams
├── scripts/         # Bronze, Silver and Gold SQL scripts
├── tests/           # Data quality validation scripts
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
2. Place the CSV files in the `datasets/` directory.
3. Create the `SupplyChainWarehouse` database.
4. Execute the Bronze layer scripts.
5. Execute the Silver layer scripts.
6. Execute the Gold layer scripts.
7. Run the data quality checks.

Update the CSV file paths before executing the data loading scripts.

---

## Tech Stack

- SQL Server
- T-SQL
- SQL Server Management Studio (SSMS)
- Data Warehouse
- Medallion Architecture
- Star Schema
- draw.io

---

## License

This project is licensed under the MIT License.

The source dataset is subject to its original licensing terms.

---

## Connect with Me

- [LinkedIn](https://www.linkedin.com/in/doğukan-yucak-618313434/)
- [GitHub](https://github.com/yucakd)
