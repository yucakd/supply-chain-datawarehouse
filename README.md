
# Supply Chain Data Warehouse

End-to-end SQL Server data warehouse built with the Bronze, Silver, and Gold architecture for the DataCo SMART Supply Chain dataset: data ingestion, cleansing, dimensional modeling, and quality checks.

The project follows the medallion architecture and focuses on supply chain operations, sales performance, profitability, customer behavior, and shipping efficiency.

---

## Architecture

| Layer | Object Type | Load | What Happens |
|---|---|---|---|
| Bronze | Tables | Full load | Raw CSV data loaded without transformations |
| Silver | Tables | Full load | Data cleansing, standardization, data type conversion and renaming |
| Gold | Views | No load | Dimensional modeling and star schema for analytics |

---

## The Source Data

The DataCo SMART Supply Chain dataset contains supply chain transactions, including customer information, product details, sales, profits, shipping methods, and delivery performance.

| Dataset | Description |
|---|---|
| `DataCoSupplyChainDataset.csv` | Supply chain transactions and operational data |

- **Source:** [Mendeley Data](https://doi.org/10.17632/8gx2fvg2k6.5)
- **License:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

---

## Data Model (Gold Layer)

### Dimensions

| View | Grain | Description |
|---|---|---|
| `dim_customer` | One row per customer | Customer details, segment and location |
| `dim_product` | One row per product | Product name, price and category |
| `dim_category` | One row per category | Product category information |
| `dim_department` | One row per department | Department information |
| `dim_geography` | One row per geographic combination | City, state, country, region and market |
| `dim_shipping` | One row per shipping combination | Shipping mode and delivery status |
| `dim_date` | One row per date | Calendar attributes, year, quarter and month |

### Facts

| View | Grain | Description |
|---|---|---|
| `fact_order_items` | One row per order item | Sales, quantity, profit, discounts, shipping duration and delivery risk |

### Data Model Diagram

The star schema is designed to support efficient business intelligence and reporting.

---

## Transformations

### Bronze → Silver

* Data cleansing and standardization.
* Data type conversion.
* Column renaming using snake_case.
* Country name standardization.
* Data quality validation.

### Silver → Gold

* Surrogate key generation.
* Fact and dimension table creation.
* Star schema modeling.
* Business metrics and calculated fields.
* Preparation of analytics-ready views.

---

## Data Quality

Quality checks are stored in the `tests/` directory.

The checks focus on:

* Duplicate records.
* Null values.
* Dimension key uniqueness.
* Referential integrity.
* Fact table consistency.
* Data reconciliation between layers.

---

## Repository Structure

```text
supply-chain-datawarehouse/
│
├── datasets/        # Source CSV dataset
├── docs/            # Architecture and data model diagrams
├── scripts/         # Bronze, Silver and Gold SQL scripts
├── tests/           # Data quality checks
├── LICENSE
└── README.md
```

---

## How to Run

### Requirements

* SQL Server
* SQL Server Management Studio (SSMS)

### Execution Steps

1. Download or locate the source CSV file in `datasets/`.
2. Create the `SupplyChainWarehouse` database.
3. Create the `bronze`, `silver`, and `gold` schemas.
4. Run the Bronze scripts and update the CSV file path.
5. Run the Silver scripts for data cleansing and transformation.
6. Run the Gold scripts to create the dimensional model.
7. Execute the quality checks in `tests/`.

---

## Tech Stack

* SQL Server
* T-SQL
* SQL Server Management Studio (SSMS)
* draw.io
* Git & GitHub

---

## License

The SQL scripts developed for this project are licensed under the [MIT License](LICENSE).

The original DataCo SMART Supply Chain dataset is distributed under the [CC BY 4.0 License](https://creativecommons.org/licenses/by/4.0/).

---

## Connect with Me

* [LinkedIn](https://www.linkedin.com/in/doğukan-yucak-618313434/)
* [GitHub](https://github.com/yucakd)
