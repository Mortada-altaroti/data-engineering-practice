# Python Code Performance & Profiling

## Project Overview

A practical Python data engineering exercise measuring execution time and memory usage for transaction revenue calculations. The goal is to identify potential performance bottlenecks before integrating processing logic into a data pipeline.

## Business Problem

Processing transaction data at scale requires correct calculations and an understanding of resource usage. This project compares two Python approaches to calculating revenue and profiles an unchanged baseline function.

## Dataset

The synthetic dataset contains 35,000 transactions with three fields:

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier |
| quantity | Number of units purchased |
| unit_price | Price per unit |

Revenue is quantity multiplied by unit price. The provided CSV has 35,000 unique IDs, no missing fields, positive quantities and nonnegative finite prices. The loop, list comprehension and baseline function produce identical revenue lists for all records.

## Runtime Measurement

The notebook uses IPython timing commands to compare list creation and revenue calculations. The figures below are preserved from the submitted notebook's saved outputs, not estimates or fresh benchmarks.

| Method | Mean time per loop | Standard deviation |
|---|---:|---:|
| list() | 172 ns | 2.13 ns |
| [] | 89.9 ns | 2.68 ns |
| For loop (initial timing) | 7.87 ms | 55.5 µs |
| List comprehension (initial timing) | 6.42 ms | 57.7 µs |
| For loop (saved timing) | 7.7743 ms | 65.5 µs |
| List comprehension (saved timing) | 6.4341 ms | 40.3 µs |

The saved timings show a difference of 1.3402 ms per loop, or approximately 17.24% lower mean runtime for the comprehension relative to the for loop.

## Runtime Profiling

Line-by-line profiling of the original calculate_revenue() function identifies its most time-consuming operations.

Total profiled runtime: **0.114622 seconds**.

| Operation | Share of profiled time |
|---|---:|
| Creating transaction pairs | 6.6% |
| For loop | 30.2% |
| Multiplication | 31.0% |
| Appending revenue values | 32.2% |

Appending results had the highest measured share; the loop and multiplication were close behind. These percentages reflect the profiled execution and are not a universal ranking of operation costs.

## Memory Profiling

### Object-size comparison

| Structure | Reported size |
|---|---:|
| Python list of 35,000 integers | 280,056 bytes |
| NumPy array containing the same integers | 280,112 bytes |
| Array size minus list size | 56 bytes |

The list size is shallow: it excludes the memory of referenced integer objects. The NumPy array in this exercise owns its contiguous data buffer, which is included in its reported size.

### Line-by-line process memory

| Measurement | Saved result |
|---|---:|
| Function entry | 148.1 MiB |
| After creating transaction pairs | 150.6 MiB |
| Pair creation increment | 2.5 MiB |
| At function return | 152.1 MiB |
| Approximate net increase, entry to return | 4.0 MiB |

Repeated-line increments in this particular profiler output include negative values. They are not independent net allocations for individual operations and should not be summed or treated as proof that an operation frees that amount of memory.

## Benchmark Limitations

- Timings depend on the machine, Python version, system load and input.
- The timing commands measure repeated execution; runtime profiling introduces instrumentation overhead.
- The two revenue implementations both construct lists. The initial measurements and saved measurements are separate runs.
- The memory profiler measures process memory at sampled execution points. Small allocations, allocator behavior and repeated-line accounting can affect the results.
- `sys.getsizeof()` does not measure the complete memory footprint of a Python list and its referenced objects.
- These figures are observations from one environment, not universal performance guarantees.
- The notebook preserves the original code, cell outputs and local profiler source paths. Additional narrative interpretation is documented here.

## Technologies and Skills

Python, pandas, NumPy, Jupyter Notebook, IPython timing commands, line_profiler, memory_profiler, and sys.getsizeof().

## How to Run

1. Extract the project and open a terminal in its root directory.
2. Install dependencies:

   ```bash
   python -m pip install -r requirements.txt
   ```

3. The original notebook reads `transactions.csv` from its working directory. To preserve the submitted code unchanged, copy the bundled data file to the project root before running:

   ```bash
   python -c "import shutil; shutil.copyfile('data/transactions.csv', 'transactions.csv')"
   ```

4. Start Jupyter:

   ```bash
   jupyter notebook
   ```

5. Open `code_performance_profiling.ipynb` and restart the kernel, then run all cells in order. The notebook uses `Out[7]`, so running cells out of order in an existing session may retrieve the wrong result. The original notebook recorded Python 3.14.3; package compatibility and measurements can vary by installation.

New runs may yield different results. The archived notebook outputs document the original execution.
