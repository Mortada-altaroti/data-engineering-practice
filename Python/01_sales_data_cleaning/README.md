# Sales Data Cleaning with Python

## Project Overview

This project demonstrates how to clean and validate sales data using Python and Pandas. The dataset contains incorrect data types, invalid values, future dates, and complete and partial duplicates.

## Project Tasks

### Task 1 — Data Inspection

- Import the CSV dataset using Pandas.
- Display the first five records.
- Inspect column data types.
- Review general dataset information.

### Task 2 — Data Type Constraints

- Remove the currency label (SAR) from the revenue column.
- Convert revenue values to integers.
- Convert order status to a categorical data type.
- Convert order dates to date values.

### Task 3 — Data Range Constraints

- Identify and remove records with quantities less than or equal to zero.
- Replace customer ratings below 1 with 1.
- Replace customer ratings above 5 with 5.
- Identify and remove records containing future order dates using the current date dynamically.

### Task 4 — Uniqueness Constraints

- Identify complete duplicate records.
- Remove complete duplicates.
- Identify partially duplicated records based on `order_id`.
- Resolve partial duplicates by calculating the average customer rating while preserving the other column values.
- Ensure that each order ID appears only once.

### Task 5 — Data Validation

Use assertion statements to verify that:

- Revenue values are integers.
- All quantities are greater than zero.
- All customer ratings are between 1 and 5.
- No future order dates exist.
- All order IDs are unique.

### Task 6 — Final Output

- Display the number of records before and after cleaning.
- Calculate the number of records removed or merged.
- Display the cleaned dataset.
- Export the cleaned data to `output.csv` without overwriting the original dataset.

## Project Results

| Metric | Result |
|---|---:|
| Original records | 30 |
| Invalid quantity records removed | 2 |
| Invalid ratings corrected | 2 |
| Future date records removed | 2 |
| Complete duplicates removed | 2 |
| Partial duplicate records merged | 2 |
| Final records | 22 |
| Record count reduction | 26.67% |

Results may vary depending on the execution date because future dates are validated dynamically.

## Skills Demonstrated

- Python
- Pandas
- Data Cleaning
- Data Quality
- Data Type Conversion
- Data Range Constraints
- Duplicate Detection and Resolution
- Data Aggregation
- Data Validation Using Assertions
- CSV File Processing