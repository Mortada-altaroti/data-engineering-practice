# Bank Marketing Data Cleaning

## Project Overview

This project cleans, transforms, and restructures bank marketing data using Python to prepare structured datasets for future PostgreSQL integration.

## Project Objectives

- Extract data from a CSV file.
- Split the original dataset into three structured datasets.
- Standardize categorical values and handle missing values.
- Convert data types and construct contact dates.
- Export cleaned datasets into separate CSV files.

## Data Processing Workflow

```mermaid
flowchart TD
    A[Raw Bank Marketing Data] --> B[Data Extraction]
    B --> C[Data Splitting]
    C --> D[Client Data]
    C --> E[Campaign Data]
    C --> F[Economic Data]
    D --> G[Data Cleaning]
    E --> H[Data Transformation]
    G --> I[client.csv]
    H --> J[campaign.csv]
    F --> K[economics.csv]
```

## Datasets

| Dataset | Rows | Columns | Description |
|---|---:|---:|---|
| bank_marketing.csv | 2,000 | 16 | Raw marketing data |
| client.csv | 2,000 | 7 | Cleaned client information |
| campaign.csv | 2,000 | 7 | Marketing campaign activities and outcomes |
| economics.csv | 2,000 | 3 | Economic indicators |

## Technical Skills

Python, Pandas, NumPy, data extraction, data cleaning, data transformation, standardization, missing value handling, data type conversion, datetime processing, and ETL fundamentals.

## Project Results

The raw dataset was transformed into three structured CSV files, preserving all records, standardizing categorical values, converting indicators to Boolean values, and formatting contact dates as YYYY-MM-DD. The datasets are prepared for future PostgreSQL integration; database loading is not part of this project.

## How to Run

1. Install dependencies: `pip install -r requirements.txt`.
2. Open `bank_marketing_cleaning.ipynb` in Jupyter from the repository root.
3. Run all cells to regenerate the processed CSV files.

## Data Source

This project is based on a DataCamp bank marketing data cleaning exercise. A synthetic dataset with a similar structure is used for demonstration purposes.

## Author

**Mortada Altaroti** — Aspiring Data Engineer
