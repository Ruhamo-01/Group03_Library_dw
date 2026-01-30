import pandas as pd
import numpy as np
import os
from dateutil import parser

# -----------------------------
# Paths
# -----------------------------
source_dir = r'D:\Group03_Library_dw\09_Source_Data'
output_dir = r'D:\Group03_Library_dw\10_Cleaned_Data'

# Create output folder if it doesn't exist
if not os.path.exists(output_dir):
    os.makedirs(output_dir)

# -----------------------------
# Load Data
# -----------------------------
digital_df = pd.read_excel(os.path.join(source_dir, 'digital_usage.xlsx'))
book_df = pd.read_csv(os.path.join(source_dir, 'book_transactions.csv'))
room_df = pd.read_csv(os.path.join(source_dir, 'room_bookings.csv'))

# -----------------------------
# Helper function to parse dates
# -----------------------------
def parse_date(x):
    try:
        return parser.parse(str(x), dayfirst=True).date()
    except Exception:
        return pd.NaT

# -----------------------------
# Cleaning digital_usage
# -----------------------------
digital_df['Date'] = digital_df['Date'].apply(parse_date)
digital_df['Date'] = pd.to_datetime(digital_df['Date'], errors='coerce')

# Standardize text
digital_df['UserType'] = digital_df['UserType'].str.title().fillna('Student')  
digital_df['ResourceType'] = digital_df['ResourceType'].str.title()
digital_df['Faculty'] = digital_df['Faculty'].replace({
    'Eng': 'Engineering',
    'ENG': 'Engineering',
    'Engr': 'Engineering',
    'English': 'English',
    'Engineering': 'Engineering'
})

# Replace 0 with NaN for Duration_Minutes
digital_df['Duration_Minutes'] = digital_df['Duration_Minutes'].replace(0, np.nan)

# Impute missing dates starting from 2024-01-01 sequentially
missing_dates = digital_df['Date'].isna()
start_date = pd.to_datetime('2024-01-01')
for idx in digital_df[missing_dates].index:
    digital_df.at[idx, 'Date'] = start_date
    start_date += pd.Timedelta(days=1)

# Impute missing durations with median
digital_df['Duration_Minutes'] = digital_df['Duration_Minutes'].fillna(digital_df['Duration_Minutes'].median())

# Remove duplicates
digital_df = digital_df.drop_duplicates()

# -----------------------------
# Cleaning book_transactions
# -----------------------------
book_df['CheckoutDate'] = book_df['CheckoutDate'].apply(parse_date)
book_df['CheckoutDate'] = pd.to_datetime(book_df['CheckoutDate'], errors='coerce')
book_df['ReturnDate'] = book_df['ReturnDate'].apply(parse_date)
book_df['ReturnDate'] = pd.to_datetime(book_df['ReturnDate'], errors='coerce')

# Impute missing dates
checkout_start = pd.to_datetime('2024-01-01')
for idx in book_df[book_df['CheckoutDate'].isna()].index:
    book_df.at[idx, 'CheckoutDate'] = checkout_start
    checkout_start += pd.Timedelta(days=1)

return_start = pd.to_datetime('2026-01-01')
for idx in book_df[book_df['ReturnDate'].isna()].index:
    book_df.at[idx, 'ReturnDate'] = return_start
    return_start += pd.Timedelta(days=1)

# Standardize Department names
book_df['Department'] = book_df['Department'].replace({
    'CS': 'Computer Science',
    'Computer science': 'Computer Science',
    'Computer Science': 'Computer Science',
    'Electronics': 'Electronics',
    'Telecommunication': 'Telecommunication',
    'Civil Engineering': 'Civil Engineering'
})

# Remove duplicates
book_df = book_df.drop_duplicates()

# -----------------------------
# Cleaning room_bookings
# -----------------------------
# Standardize RoomNumber
room_df['RoomNumber'] = room_df['RoomNumber'].replace({
    'Room101': 'R101',
    'R-101': 'R101',
    'R101': 'R101',
    'R102': 'R102',
    'R103': 'R103',
    'R104': 'R104',
    'R105': 'R105',
    'R106': 'R106',
    'R107': 'R107',
    'Room108': 'R108'
})

# Parse and impute BookingDate
room_df['BookingDate'] = room_df['BookingDate'].apply(parse_date)
room_df['BookingDate'] = pd.to_datetime(room_df['BookingDate'], errors='coerce')

booking_start = pd.to_datetime('2024-01-01')
for idx in room_df[room_df['BookingDate'].isna()].index:
    room_df.at[idx, 'BookingDate'] = booking_start
    booking_start += pd.Timedelta(days=1)

# Standardize TimeSlot
room_df['TimeSlot'] = room_df['TimeSlot'].replace({
    'Morning': '08:00-12:00',
    'AM': '08:00-12:00',
    '8AM-10AM': '08:00-10:00',
    'PM': '13:00-17:00',
    '9AM-11AM': '09:00-11:00'
})

# Fill missing StudentID as 'Student'
room_df['StudentID'] = room_df['StudentID'].fillna('STU-2024-011')

# Remove duplicates
room_df = room_df.drop_duplicates()

# Ensure all dates are in YYYY-MM-DD format
# -----------------------------
digital_df['Date'] = digital_df['Date'].dt.strftime('%Y-%m-%d')
book_df['CheckoutDate'] = book_df['CheckoutDate'].dt.strftime('%Y-%m-%d')
book_df['ReturnDate'] = book_df['ReturnDate'].dt.strftime('%Y-%m-%d')
room_df['BookingDate'] = room_df['BookingDate'].dt.strftime('%Y-%m-%d')

# -----------------------------
# Save cleaned CSVs
# -----------------------------
digital_df.to_csv(os.path.join(output_dir, 'digital_usage_cleaned.csv'), index=False)
book_df.to_csv(os.path.join(output_dir, 'book_transactions_cleaned.csv'), index=False)
room_df.to_csv(os.path.join(output_dir, 'room_bookings_cleaned.csv'), index=False)

print("All cleaned datasets saved successfully in:", output_dir)

