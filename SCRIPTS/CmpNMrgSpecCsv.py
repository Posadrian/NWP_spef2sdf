#!/usr/bin/env python
# coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import csv
import sys



import pandas as pd
import sys

def compare_and_output(golden_file, new_file):
    # Read CSV files
    golden_df = pd.read_csv(golden_file, header=0)
    new_df = pd.read_csv(new_file, header=0)
#
#    duplicates_golden = golden_df[golden_df.duplicated('Port', keep=False)]
#
#    # Write these rows to a new CSV file
#    if not duplicates_golden.empty:
#        duplicates_golden.to_csv('multi_port_entry_golden1.csv', index=False)
#
#    # Find rows in new_df with duplicate name entries
#    duplicates_new = new_df[new_df.duplicated('Port', keep=False)]
#
#    # Write these rows to a new CSV file
#    if not duplicates_new.empty:
#        duplicates_new.to_csv('multi_port_entry_new1.csv', index=False)
#        
    # Find unique entries based on the name column
    only_new = new_df[~new_df['Port'].isin(golden_df['Port'])]
    only_golden = golden_df[~golden_df['Port'].isin(new_df['Port'])]

    # Write unique entries to separate files
    only_new.to_csv('only_new.csv', index=False)
    only_golden.to_csv('only_golden.csv', index=False)

    # Find common entries and compare for differences
    common_names = new_df[new_df['Port'].isin(golden_df['Port'])]['Port']
    with open('common_port_differences.log', 'w') as log_file:
        for name in common_names:
            golden_row = golden_df[golden_df['Port'] == name].squeeze()  # Convert DataFrame to Series
            new_row = new_df[new_df['Port'] == name].squeeze()

            # Compare columns for differences
            for col in golden_df.columns:
                golden_val = golden_row[col]
                new_val = new_row[col]
                if pd.isna(golden_val) and pd.isna(new_val):
                    continue  # both values are empty, so skip


                if golden_row[col] != new_row[col]:
                    log_file.write(f"Name: {name}, Column: {col} - Golden: {golden_row[col]}, New: {new_row[col]}\n")


    # Identify names with multiple entries in the golden DataFrame
#    multi_entry_names_golden = golden_df[golden_df.duplicated('Port', keep=False)]['Port'].unique()
#
#    # Filter these entries and write them to multi_port_entry_golden.csv
#    multi_entries_golden = golden_df[golden_df['Port'].isin(multi_entry_names_golden)]
#    multi_entries_golden.to_csv('multi_port_entry_golden.csv', index=False)
#
#    # Identify names with multiple entries in the new DataFrame
#    multi_entry_names_new = new_df[new_df.duplicated('Port', keep=False)]['Port'].unique()
#
#    # Filter these entries and write them to multi_port_entry_new.csv
#    multi_entries_new = new_df[new_df['Port'].isin(multi_entry_names_new)]
#    multi_entries_new.to_csv('multi_port_entry_new.csv', index=False)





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

