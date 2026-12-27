# Python Project 02 — Text and Categorical Data Cleaning

## Project Overview

Clean and validate a synthetic customer-support dataset using Python, Pandas, and NumPy. The project covers membership constraints, categorical data standardization, category creation, text cleaning, and data validation.

## Completed Tasks

### Task 1 — Data Inspection
- Load the raw dataset and reference categories.
- Inspect dataset dimensions, data types, unique categories, and value frequencies.

### Task 2 — Membership Constraints
- Identify invalid branch codes and issue types using set differences.
- Filter records using membership conditions.
- Separate valid and invalid records, including records that violate both conditions without counting them twice.
- Retain only valid records for subsequent cleaning.

### Task 3 — Value Consistency
- Convert contact channel and satisfaction values to lowercase.
- Remove leading and trailing whitespace.

### Task 4 — Creating Categories
- Create `wait_type` from `wait_min` using fixed waiting-time intervals:
  - Short: 0–15 minutes.
  - Medium: more than 15 and up to 45 minutes.
  - Long: more than 45 minutes.
- Include zero-minute waiting times in the short category.

### Task 5 — Distribution-Based Categories
- Divide order values into three approximately equal-sized groups: low, medium, and high.
- Preserve the original order values.

### Task 6 — Mapping Categories
- Create `day_week` by mapping Monday–Friday to weekday and Saturday–Sunday to weekend.
- Preserve the original day column.

### Task 7 — Text Data Cleaning
- Standardize the international phone prefix from `+` to `00`.
- Remove non-numeric characters using regular expressions.
- Preserve leading zeros by treating phone numbers as text.
- Replace phone numbers that do not contain exactly 14 digits with missing values.

### Task 8 — Data Validation and Output
- Use an assertion to confirm that all non-missing phone numbers contain exactly 14 digits.
- Export the cleaned dataset to CSV without an additional index column.
- Preserve the original input file.

## Results

| Metric | Result |
|---|---:|
| Raw records | 84 |
| Rejected records | 6 |
| Cleaned records | 78 |
| Final columns | 13 |
| Valid phone numbers | 73 |
| Invalid phone numbers replaced with missing values | 5 |
| Remaining unauthorized categories | 0 |
| Remaining invalid non-missing phone numbers | 0 |

## Tools

- Python
- Pandas
- NumPy
- Jupyter Notebook

All records are synthetic and intended for educational use.

## Files

| File | Description |
|---|---|
| `input.csv` | Original synthetic support tickets |
| `categories.csv` | Allowed branch and issue categories |
| `solution.ipynb` | Original notebook with saved outputs |
| `solution.py` | Python version of the notebook |
| `output.csv` | Cleaned dataset |

## How to Run

Run from this project directory:

```bash
pip install pandas numpy
python solution.py
```

Alternatively, open `solution.ipynb` in Jupyter and run all cells. The script writes `output.csv` and preserves the input files. Phone numbers are text identifiers; read the output with a string dtype for `phone_number` to preserve leading zeros.
