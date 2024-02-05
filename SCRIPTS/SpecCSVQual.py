#!/usr/bin/env python
# coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import csv
import sys
import pandas as pd
import argparse

def check_csv_quality(csv_file):
    # Read CSV with the first line as header
    df = pd.read_csv(csv_file)

    if df.empty:
        print("The provided CSV file is empty.")
        return

    required_columns = ['Port', 'RefClock', 'Status', 'FeedthruPort']
    if not all(column in df.columns for column in required_columns):
        missing_cols = [col for col in required_columns if col not in df.columns]
        print(f"The CSV file doesn't have the necessary columns {', '.join(missing_cols)}.")
        return


    with open("SpecCSV_Qual.log", "w") as log_file1:
        # Check for duplicates based on "Port" and "RefClock"
        filtered_df = df[(df['FeedthruPort'].fillna('').astype(str).str.strip() == '') | (df['FeedthruPort'].fillna('').astype(str).str.strip() == 'NA')]
        duplicates = filtered_df[filtered_df.duplicated(subset=['Port', 'RefClock', 'RefClkEdge'], keep=False)]

        # Filter out rows where FT is empty or NA

        filtered_df = df[(df['FeedthruPort'].fillna('').astype(str).str.strip() != '') & (df['FeedthruPort'].fillna('').astype(str).str.strip() != 'NA')]
        duplicates1 = filtered_df[filtered_df.duplicated(subset=['Port', 'FeedthruPort'], keep=False)]

        col1 = set(df['Port'])
        col2 = set(df['FeedthruPort'].dropna())
        #Find any entry in FT column which is not part of Port Column
        missing_ent = col2 - col1

        # If duplicates exist, write them to a log file
        if not duplicates.empty:
            with open("duplicate_entries.log", "w") as log_file:
                log_file1.write("\n### DUPLICATED CLOCKED ROWS###\n")
                for index, row in duplicates.iterrows():
                    log_file.write(f"[ERROR]: {row['Port']} and {row['RefClock']} have duplicate entry\n")
                    log_file.write(f"Row {index + 1}: {row.tolist()}\n\n")
                    log_file1.write(f"[ERROR]: {row['Port']} and {row['RefClock']} have duplicate entry\n")
                    log_file1.write(f"Row {index + 1}: {row.tolist()}\n\n")
                log_file.write("\n")
                log_file1.write("\n")
        if not duplicates1.empty:
            with open("duplicate_entries.log", "a") as log_file:
                log_file1.write("\n### DUPLICATED FT ROWS###\n")
                for index, row in duplicates1.iterrows():
                    log_file.write(f"[ERROR]: {row['Port']} and {row['FeedthruPort']} have duplicate entry\n")
                    log_file.write(f"Row {index + 1}: {row.tolist()}\n\n")
                    log_file1.write(f"[ERROR]: {row['Port']} and {row['FeedthruPort']} have duplicate entry\n")
                    log_file1.write(f"Row {index + 1}: {row.tolist()}\n\n")
                log_file.write("\n")
                log_file1.write("\n")

        if missing_ent:
            with open("duplicate_entries.log", "a") as log_file:
                log_file1.write("\n### ROWS which have FT pin which do not have corresponding Port Entry###\n")
                log_file.write("\n### ROWS which have FT pin which do not have corresponding Port Entry###\n")
                for entry in missing_ent:
                    log_file.write(f"\n {entry} has no entry in Port Field\n")
                    log_file1.write(f"\n {entry} has no entry in Port Field\n")
                log_file.write("\n")
                log_file1.write("\n")
            

        invalid_status = df[~df['Status'].fillna('').isin(['DE_REQ', 'STO_UPD', '', 'DEF', 'HEALER', 'CRIT_FRZ'])]
        if not invalid_status.empty:
            with open("invalid_status_entries.log", "w") as log_file:
                log_file1.write("\n###INVALID STATUS ###\n")
                for index, row in invalid_status.iterrows():
                    log_file.write(f"[WARNING]: Row {index + 1} has invalid status {row['Status']}\n")
                    log_file.write(f"Row {index + 1}: {row.tolist()}\n\n")
                    log_file1.write(f"[WARNING]: Row {index + 1} has invalid status {row['Status']}\n")
                    log_file1.write(f"Row {index + 1}: {row.tolist()}\n\n")
                log_file.write("\n")
                log_file1.write("\n")
        # Check if clock column is empty and FT is not empty or NaN
        #invalid_clock_ft = df[df['RefClock'].astype(str).fillna('').str.strip() == '']
        invalid_clock_ft_1 = df[df['RefClock'].fillna('').astype(str).str.strip() == '']
        invalid_clock_ft_2 = invalid_clock_ft_1[invalid_clock_ft_1['FeedthruPort'].fillna('').astype(str).str.strip().isin(['', 'NA'])]
        invalid_clock_ft = invalid_clock_ft_2[invalid_clock_ft_2['PortType'].astype(str).str.strip() != 'clock']
        #invalid_clock_ft = invalid_clock_ft[invalid_clock_ft['FeedthruPort'].fillna('').str.strip() == 'NA']


        if not invalid_clock_ft.empty:
            with open("invalid_entries.log", "w") as log_file:
                log_file1.write("\n###INVALID ENTRIES - Each Entry should be either clocked or FT###\n")
                log_file.write("\n###INVALID ENTRIES - Each Entry should be either clocked or FT###\n")
                for index, row in invalid_clock_ft.iterrows():
                    log_file.write(f"[ERROR]: Row {index + 1} has empty clock and also empty FT value: {row['FeedthruPort']}\n")
                    log_file.write(f"Row {index + 1}: {row.tolist()}\n\n")
                    log_file1.write(f"[ERROR]: Row {index + 1} has empty clock and also empty FT value: {row['FeedthruPort']}\n")
                    log_file1.write(f"Row {index + 1}: {row.tolist()}\n\n")
                log_file.write("\n")
                log_file1.write("\n")

        legal_values_dict = {
            'Dir':  ['in', 'out'],
            'RefClkEdge':  ['r', 'f'],
            'PortType': ['data', 'clock'],
            }
        illegal_count = 0

        for col, legal_values in legal_values_dict.items():
            illegal_entries = df[~df[col].fillna('').isin(legal_values)]
            if not illegal_entries.empty:
                with open("invalid_entries.log", "a") as log_file:
                    log_file1.write(f"\n###INVALID ENTRIES - Invalid entries for various field###\n### Allowed entries {legal_values_dict} ###\n\n")
                    log_file.write(f"\n###INVALID ENTRIES - Invalid entries for various field###\n### Allowed entries {legal_values_dict} ###\n\n")
                    for index, row in illegal_entries.iterrows():
                        log_file.write(f"[ERROR]: Row {index + 1} has Illegal value for column {col} : {row[col]}\n")
                        log_file.write(f"Row {index + 1}: {row.tolist()}\n\n")
                        log_file1.write(f"[ERROR]: Row {index + 1} has Illegal value for column {col} : {row[col]} \n")
                        log_file1.write(f"Row {index + 1}: {row.tolist()}\n\n")
                    log_file.write("\n")
                    log_file1.write("\n")
            illegal_count = illegal_count + illegal_entries.shape[0]



        # List of columns to be excluded from the empty check
        excluded_columns = ['Status', 'Comment', 'RefClock', 'FeedthruPort', 'Update', 'Slack', 'RefClockPin', 'PortType']
        # List of columns to check for emptiness
        check_columns = [col for col in df.columns if col not in excluded_columns]

        empty_fields_rows = pd.DataFrame()

        # Iterate over the columns and filter rows with empty values
        for col in check_columns:
            #empty_in_col = df[df[col].fillna('').str.strip() == '']
            empty_in_col = df[df[col].fillna('').apply(lambda x: str(x).strip()) == '']

            if not empty_in_col.empty:
                #empty_fields_rows = pd.concat([empty_fields_rows, empty_in_col])
                #if not empty_fields_rows.empty:
                # Remove duplicate rows, since a row might have empty values in multiple columns
                empty_in_col = empty_in_col.drop_duplicates()
                with open("invalid_entries.log", "a") as log_file:
                    log_file1.write(f"\n###INVALID ENTRIES - Empty Required fields###\n### These columns are not checked {excluded_columns} ###\n")
                    log_file.write(f"\n###INVALID ENTRIES - Empty Required fields###\n### These columns are not checked {excluded_columns} ###\n")
                    for index, row in empty_in_col.iterrows():
                        #log_file.write(f"[ERROR]: Row {index + 1} has empty fields excluding the excluded columns.\n")
                        #log_file1.write(f"[ERROR]: Row {index + 1} has empty fields excluding the excluded columns.\n")
                        #for col in check_columns:
                        log_file.write(f"[ERROR]:Row {index + 1}: has empty field on \"{col}\": {row[col]}  \n{row.tolist()}\n\n")
                        log_file1.write(f"[ERROR]:Row {index + 1}:  has empty field on \"{col}\": {row[col]}  \n{row.tolist()}\n\n")
                    log_file.write("\n")
                    log_file1.write("\n")


        clk1_count = df[df['RefClock'].astype(str) == 'default_clk'].shape[0]
        clk2_count = df[df['RefClock'].astype(str) == 'fscanclk_shift_pulsegen'].shape[0]
        DE_count = df[df['Status'].astype(str) == 'DE_REQ'].shape[0]
        STO_count = df[df['Status'].astype(str) == 'STO_UPD'].shape[0]
        #log_file1.write(f"\n##############################################################\nChecked CSV file {csv_file}\n[ERROR_SUMMARY]  : {duplicates.shape[0]} duplicate rows  \n[ERROR_SUMMARY]  : {duplicates1.shape[0]} duplicate FT rows  \n[WARNING_SUMMARY]: {invalid_status.shape[0]} rows with invalid status \n[ERROR_SUMMARY]  : {invalid_clock_ft.shape[0]} invalid entries with no clock or FT\n[ERROR_SUMMARY]  : {empty_fields_rows.shape[0]} invalid entries with empty fields\n[INFO_SUMMARY]   : {clk1_count} rows have default_clk spec\n[INFO_SUMMARY]   : {clk2_count} rows have fscanclk_shift_pulsegen spec\n")
        log_file1.write(f"\n##############################################################\nChecked CSV file {csv_file}\n")
        log_file1.write(f"[ERROR_SUMMARY]  : {duplicates.shape[0]} duplicate rows  \n[ERROR_SUMMARY]  : {duplicates1.shape[0]} duplicate FT rows  \n[ERROR_SUMMARY]  : {invalid_clock_ft.shape[0]} invalid entries with no clock or FT\n[ERROR_SUMMARY]  : {empty_fields_rows.shape[0]} invalid entries with empty fields\n")
        log_file1.write(f"[ERROR_SUMMARY]  : {len(missing_ent)} missing corresponding Port entries for FeedThruPort  \n[ERROR_SUMMARY]  : {illegal_count} entries with illegal entries  \n")
        log_file1.write(f"[WARNING_SUMMARY]: {invalid_status.shape[0]} rows with invalid status \n")
        log_file1.write(f"[INFO_SUMMARY]   : {clk1_count} rows have default_clk spec\n[INFO_SUMMARY]   : {clk2_count} rows have fscanclk_shift_pulsegen spec\n")
        log_file1.write(f"[INFO_SUMMARY]   : {DE_count} rows have DE_REQ Status\n[INFO_SUMMARY]   : {STO_count} rows have STO_UPD Status\n")

    #print(f"\nChecked CSV file {csv_file}\n[ERROR_SUMMARY]  : {duplicates.shape[0]} duplicate rows  \n[ERROR_SUMMARY]  : {duplicates1.shape[0]} duplicate FT rows  \n[WARNING_SUMMARY]: {invalid_status.shape[0]} rows with invalid status \n[ERROR_SUMMARY]  : {invalid_clock_ft.shape[0]} invalid entries with no clock or FT\n[ERROR_SUMMARY]  : {empty_fields_rows.shape[0]} invalid entries with empty fields\n[INFO_SUMMARY]   : {clk1_count} rows have default_clk spec\n[INFO_SUMMARY]   : {clk2_count} rows have fscanclk_shift_pulsegen spec\n")
    print(f"\n##############################################################\nChecked CSV file {csv_file}\n")
    print(f"[ERROR_SUMMARY]  : {duplicates.shape[0]} duplicate rows  \n[ERROR_SUMMARY]  : {duplicates1.shape[0]} duplicate FT rows  \n[ERROR_SUMMARY]  : {invalid_clock_ft.shape[0]} invalid entries with no clock or FT\n[ERROR_SUMMARY]  : {empty_fields_rows.shape[0]} invalid entries with empty fields")
    print(f"[ERROR_SUMMARY]  : {len(missing_ent)} missing corresponding Port entries for FeedThruPort  \n[ERROR_SUMMARY]  : {illegal_count} entries with illegal entries  \n")
    print(f"[WARNING_SUMMARY]: {invalid_status.shape[0]} rows with invalid status ")
    print(f"[INFO_SUMMARY]   : {clk1_count} rows have default_clk spec\n[INFO_SUMMARY]   : {clk2_count} rows have fscanclk_shift_pulsegen spec")
    print(f"[INFO_SUMMARY]   : {DE_count} rows have DE_REQ Status\n[INFO_SUMMARY]   : {STO_count} rows have STO_UPD Status\n")



    #print(f"Checked CSV file. Found {duplicates.shape[0]} duplicate rows based on name and RefClock.")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Check quality of a CSV file.")
    parser.add_argument("csv_file", help="Path to the CSV file to be checked.")
    args = parser.parse_args()

    check_csv_quality(args.csv_file)


