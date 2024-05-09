#!/usr/intel/bin/python3.10.8
import UsrIntel.R1
import pandas as pd
import sys

# Check if the correct number of arguments are provided
if len(sys.argv) != 3:
    print("Usage: python merge_csv_files.py <file1.csv> <file2.csv>")
    sys.exit(1)

# Get file paths from command-line arguments
file1_path = sys.argv[1]
file2_path = sys.argv[2]
output_file_path = 'merged_file.csv'

# Read the files into pandas DataFrames
df1 = pd.read_csv(file1_path)
df1.columns = df1.columns.str.strip()
df2 = pd.read_csv(file2_path)

# Create a dictionary from df2 with Port as keys and RefClock, RefClkEdge as values
ref_clock_dict = df2.set_index('Port')[['RefClock', 'RefClkEdge']].to_dict('index')

# Define a function to apply to Startpoint and Endpoint columns in df1
def add_ref_clock_info(row, ref_dict):
    startpoint = row['Startpoint']
    endpoint = row['Endpoint']
    # Check if Startpoint or Endpoint contains the Port
    for port in ref_dict.keys():
        if port in startpoint or port in endpoint:
            # If found, return the corresponding RefClock and RefClkEdge
            return pd.Series([ref_dict[port]['RefClock'], ref_dict[port]['RefClkEdge']])
    # If not found, return NaN
    return pd.Series([pd.NA, pd.NA])

# Apply the function to df1 and create new columns
df1[['RefClock', 'RefClkEdge']] = df1.apply(add_ref_clock_info, axis=1, ref_dict=ref_clock_dict)

# Write the merged DataFrame to a new file
df1.to_csv(output_file_path, index=False)

print(f'Merged file saved as {output_file_path}')

