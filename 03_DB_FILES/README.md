# Library Data Warehouse

## Project Overview
This project implements a **library data warehouse** using a star schema. The data warehouse integrates **book transactions, digital usage, and room bookings** from cleaned CSV datasets into a single fact table with supporting dimension tables.  

The goal is to enable **efficient reporting and analysis** of library usage patterns.

---

## File Descriptions

| File | Description |
|------|-------------|
| `01_create_database.sql` | SQL to create the `library_dw` database |
| `02_create_staging_tables.sql` | SQL to create staging tables for loading cleaned CSV data |
| `03_create_dimension_tables.sql` | SQL to create dimension tables (`dim_date`, `dim_item`, `dim_room`, `dim_student`) |
| `04_create_fact_table.sql` | SQL to create fact table (`fact_libraryusage`) |
| `sample_data.sql` | SQL queries used to populate dimension and fact tables |
| `05_create_indexes.sql` | SQL to create indexes for optimization |
| `README.md` | Database setup and instructions |

---

## Database Setup Instructions

Follow these steps to set up the library data warehouse:

### 1. Create the Database
1. Open **phpMyAdmin** or MySQL Workbench.
2. Run the script `01_create_database.sql` to create the `library_dw` database.

### 2. Create Staging Tables
1. Switch to the `library_dw` database.
2. Run `02_create_staging_tables.sql` to create tables for staging your cleaned CSV data.

### 3. Load Cleaned Data
1. Use the Python ETL script (`load_data.py`) to load your cleaned CSV datasets into the staging tables.
2. Ensure all CSV paths are correct in the script before running.

### 4. Create Dimension Tables
1. Run `03_create_dimension_tables.sql` to create the dimension tables:
   - `dim_date`
   - `dim_item`
   - `dim_room`
   - `dim_student`

### 5. Populate Dimension and Fact Tables
1. Run `sample_data.sql` to populate the dimension and fact tables using data from the staging tables.

### 6. Create Fact Table
1. Run `04_create_fact_table.sql` to create the `fact_libraryusage` table.

### 7. Create Indexes (Optional but Recommended)
1. Run `05_create_indexes.sql` to optimize queries and improve performance.

---

## Notes
- Ensure that all CSV files are cleaned and correctly formatted before loading into the staging tables.
- All tables follow a **star schema**:
  - One **fact table**: `fact_libraryusage`
  - Four **dimension tables**: `dim_date`, `dim_item`, `dim_room`, `dim_student`
- Indexes are added to **primary keys** and frequently queried columns for better performance.

---

## Contact
For any questions about the setup or scripts, please contact **[Your Name / Group Name]**.
