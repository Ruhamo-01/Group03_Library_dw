import pandas as pd
import mysql.connector
from mysql.connector import Error

# -----------------------------
# Paths to cleaned CSVs
# -----------------------------
digital_csv = r'D:\Group03_Library_dw\10_Cleaned_Data\digital_usage_cleaned.csv'
book_csv    = r'D:\Group03_Library_dw\10_Cleaned_Data\book_transactions_cleaned.csv'
room_csv    = r'D:\Group03_Library_dw\10_Cleaned_Data\room_bookings_cleaned.csv'

# -----------------------------
# Load CSVs with date parsing
# -----------------------------
digital_df = pd.read_csv(digital_csv, parse_dates=['Date'])
book_df    = pd.read_csv(book_csv, parse_dates=['CheckoutDate', 'ReturnDate'])
room_df    = pd.read_csv(room_csv, parse_dates=['BookingDate'])

# Ensure dates are in YYYY-MM-DD format
digital_df['Date']       = digital_df['Date'].dt.strftime('%Y-%m-%d')
book_df['CheckoutDate']  = book_df['CheckoutDate'].dt.strftime('%Y-%m-%d')
book_df['ReturnDate']    = book_df['ReturnDate'].dt.strftime('%Y-%m-%d')
room_df['BookingDate']   = room_df['BookingDate'].dt.strftime('%Y-%m-%d')

# -----------------------------
# Connect to MySQL
# -----------------------------
try:
    conn = mysql.connector.connect(
        host='localhost',       
        user='root',            
        password='',            
        database='library_dw'  
    )
    cursor = conn.cursor()
    print("Connected to MySQL database successfully")
except Error as e:
    print("Error connecting to MySQL:", e)
    exit()

# Create Staging Tables
staging_queries = {
    "digital_usage_stg": """
        CREATE TABLE IF NOT EXISTS digital_usage_stg (
            Date DATE,
            UserType VARCHAR(50),
            ResourceType VARCHAR(50),
            Faculty VARCHAR(50),
            DownloadCount INT,
            Duration_Minutes FLOAT
        );
    """,
    "book_transactions_stg": """
        CREATE TABLE IF NOT EXISTS book_transactions_stg (
            TransactionID INT,
            StudentID VARCHAR(20),
            BookISBN VARCHAR(20),
            CheckoutDate DATE,
            ReturnDate DATE,
            Department VARCHAR(50),
            BookCategory VARCHAR(50)
        );
    """,
    "room_bookings_stg": """
        CREATE TABLE IF NOT EXISTS room_bookings_stg (
            BookingID INT,
            RoomNumber VARCHAR(10),
            BookingDate DATE,
            TimeSlot VARCHAR(20),
            StudentID VARCHAR(20),
            DurationHours FLOAT,
            Purpose VARCHAR(50)
        );
    """
}

for table, query in staging_queries.items():
    cursor.execute(query)
    print(f"Staging table '{table}' created or already exists.")

# Load data into staging tables (handling NaN)
def load_to_staging_bulk(df, table_name):
    columns = ", ".join(df.columns)
    placeholders = ", ".join(["%s"] * len(df.columns))
    sql = f"INSERT INTO {table_name} ({columns}) VALUES ({placeholders})"
    # Convert NaN to None for MySQL
    data = [tuple(x if pd.notnull(x) else None for x in row) for row in df.to_numpy()]
    cursor.executemany(sql, data)
    conn.commit()
    print(f"Data loaded into '{table_name}' successfully ({len(df)} rows)")

# Load each dataset
load_to_staging_bulk(digital_df, "digital_usage_stg")
load_to_staging_bulk(book_df, "book_transactions_stg")
load_to_staging_bulk(room_df, "room_bookings_stg")

# -----------------------------
# Close connection
cursor.close()
conn.close()
print("MySQL connection closed. Staging tables are ready.")
