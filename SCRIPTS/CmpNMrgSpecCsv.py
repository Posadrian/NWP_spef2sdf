#!/usr/bin/env python
# coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import csv
import sys
import pandas as pd
import math
import numpy as np

def write_difference_to_log(name, col, golden_val, new_val, status, approved_log_file, unapproved_log_file, log_file):
    message = f"Name: {name}, Column: {col} - Golden: {golden_val}, New: {new_val}\n"
    log_file.write(message)
    if status in ["DE_REQ", "STO_UPD"] and col != "Status":
        approved_log_file.write(message)
    else:
        unapproved_log_file.write(message)


def write_difference_to_log1(name, col, golden_val, new_val, log_file):
    log_file.write(f"Name: {name}, Column: {col} - Golden: {golden_val}, New: {new_val}\n")

def compare_rows(golden_row, new_row, approved_log_file, unapproved_log_file, log_file):
    for col in check_columns:
        golden_val = golden_row[col]
        new_val = new_row[col]
        
        if pd.isna(golden_val) and pd.isna(new_val):
            continue  # Both values are NaN
        
        if isinstance(golden_val, (int, float)) and isinstance(new_val, (int, float)):
            if not np.isclose(golden_val, new_val, rtol=1e-9):
                write_difference_to_log(golden_row['Port'], col, golden_val, new_val, golden_row['Status'], approved_log_file, unapproved_log_file, log_file)
        else:
            if golden_val != new_val:
                write_difference_to_log(golden_row['Port'], col, golden_val, new_val, golden_row['Status'], approved_log_file, unapproved_log_file, log_file)

def compare_csvs(golden_df, new_df):
    excluded_columns = ['Comment', 'Update', 'Slack', 'RefClockPin', 'PortType']
    global check_columns
    check_columns = [col for col in golden_df.columns if col not in excluded_columns]

    with open('CommonPortDiffApp.log', "w") as approved_log_file, open('CommonPortDiff.log', "w") as unapproved_log_file, open('common_port_differences.log', "w") as log_file:
        for port_val, new_group in new_df.groupby('Port'):
            if port_val in golden_df['Port'].values:
                golden_group = golden_df[golden_df['Port'] == port_val]
                for _, new_row in new_group.iterrows():
                    for _, golden_row in golden_group.iterrows():
                        compare_rows(golden_row, new_row, approved_log_file, unapproved_log_file, log_file)



def compare_and_output(golden_file, new_file):
    # Read CSV files
    #golden_df = pd.read_csv(golden_file, header=0, low_memory=False)
    #new_df = pd.read_csv(new_file, header=0, low_memory=False)
    golden_df = pd.read_csv(golden_file, header=0)
    new_df = pd.read_csv(new_file, header=0)

    # Find unique entries based on the name column
    ###only_new = new_df[(~new_df['Port'].isin(golden_df['Port'])) | (~new_df['Port'].isin(golden_df['Port']))(~new_df['Port'].isin(golden_df['Port']))]
    only_new = new_df[~new_df['Port'].isin(golden_df['Port'])]
    only_golden = golden_df[~golden_df['Port'].isin(new_df['Port'])]

    # Write unique entries to separate files
    only_new.to_csv('only_new.csv', index=False, header=False)
    only_golden.to_csv('only_golden.csv', index=False, header=False)

    # Convert the 'Status' column to strings
    new_df['Status'] = new_df['Status'].astype(str)
    # Convert the 'Status' column to strings
    golden_df['Status'] = golden_df['Status'].astype(str)

    # Check in new_df
    new_status_check = new_df[(new_df['Status'] == 'DE_REQ') | (new_df['Status'] == 'STO_UPD')]

    # Check in golden_df
    golden_status_check = golden_df[(golden_df['Status'] == 'DE_REQ') | (golden_df['Status'] == 'STO_UPD')]

    # Concatenate the two DataFrames vertically
    concatenated_df = pd.concat([golden_status_check, new_status_check], ignore_index=True)
    concatenated_df.to_csv('STO_DE_REVIEW_Status.csv', index=False)

    # Find common entries and compare for differences
    compare_csvs(golden_df, new_df)



    #    common_names = new_df[new_df['Port'].isin(golden_df['Port'])]['Port']
#    with open('common_port_differences.log', 'w') as log_file:
#        for name in common_names:
#            golden_row = golden_df[golden_df['Port'] == name].squeeze()  # Convert DataFrame to Series
#            new_row = new_df[new_df['Port'] == name].squeeze()
#
#            # Compare columns for differences
#            excluded_columns = ['Comment', 'Update', 'Slack', 'RefClockPin', 'PortType']
#            check_columns = [col for col in golden_df.columns if col not in excluded_columns]
#
#
#            for col in check_columns:
#                golden_val = golden_row[col]
#                new_val = new_row[col]
#                if pd.isna(golden_val) and pd.isna(new_val):
#                    continue  # both values are empty, so skip
#                if isinstance(golden_row[col], float) and isinstance(new_row[col], float):
#                    if not math.isclose(golden_row[col], new_row[col], rel_tol=1e-9):  # You can adjust the tolerance as needed
#                        log_file.write(f"Name: {name}, Column: {col} - Golden: {golden_row[col]}, New: {new_row[col]}\n")
#                else:
#                    if golden_row[col] != new_row[col]:
#                        log_file.write(f"Name: {name}, Column: {col} - Golden: {golden_row[col]}, New: {new_row[col]}\n")




if __name__ == '__main__':
    if '-golden' in sys.argv and '-new' in sys.argv:
        golden_index = sys.argv.index('-golden') + 1
        new_index = sys.argv.index('-new') + 1

        if golden_index < len(sys.argv) and new_index < len(sys.argv):
            golden_csv = sys.argv[golden_index]
            new_csv = sys.argv[new_index]

            
            compare_and_output(golden_csv, new_csv)
        else:
            print("Please specify file names after -golden and -new flags.")
    else:
        print("Usage: python CmpNMrgSpecCsv.py -golden golden_file.csv -new new_file.csv")

