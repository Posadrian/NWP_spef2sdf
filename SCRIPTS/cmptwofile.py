#!/usr/intel/bin/python3.7.4
import UsrIntel.R1
import pandas as pd
import sys
import os

def compare_files(file1_path, file2_path):
    # Extract base names without extension for output file naming
    file1_base = os.path.splitext(os.path.basename(file1_path))[0]
    file2_base = os.path.splitext(os.path.basename(file2_path))[0]

    # Read the files into pandas DataFrames without headers
    df1 = pd.read_csv(file1_path, header=None, skip_blank_lines=True)
    df2 = pd.read_csv(file2_path, header=None, skip_blank_lines=True)

    # Ensure the dataframes have the same number of columns
    if df1.shape[1] != df2.shape[1]:
        print("Error: The files do not have the same number of columns.")
        return

    # Use the first column for comparison, adjust if necessary
    comparison_column = 0

    # Find common rows
    common_rows = pd.merge(df1, df2, how='inner', on=[comparison_column])

    # Find unique rows in each file
    unique_to_file1 = pd.concat([df1, common_rows]).drop_duplicates(keep=False)
    unique_to_file2 = pd.concat([df2, common_rows]).drop_duplicates(keep=False)

    # Write results to files using actual file names
    common_rows.to_csv(f'same_{file1_base}_{file2_base}.csv', index=False, header=False)
    unique_to_file1.to_csv(f'only_{file1_base}.csv', index=False, header=False)
    unique_to_file2.to_csv(f'only_{file2_base}.csv', index=False, header=False)

if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Usage: script.py <file1.csv> <file2.csv>")
    else:
        file1, file2 = sys.argv[1], sys.argv[2]
        compare_files(file1, file2)

