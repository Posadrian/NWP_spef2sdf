#!/usr/bin/env python
# coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import csv
import sys
import pandas as pd
import os
import re
import logging
import argparse

args = argparse.ArgumentParser(
        prog = 'FabOvrd.py',
        description = 'Fabric override script ')
#args.add_argument('-dioc', '--vrf_csv', action='store')
args.add_argument('-gcsv', action='store' , type=str , help = 'required input : golden fab  override')
args.add_argument('-ispec' , action='store' , type=str , help = 'required input : input csv')
args.add_argument('-tag' , action='store' , type=str , help = 'required input : tag to be used')
args.add_argument('-ospec' , action='store' , type=str , help = 'optional input : output file name, if not specified it is output_file.csv')




# Step 1: Specify the paths to your CSV files
#file1_path = '/nfs/site/disks/xpg_dmrhub_0158/pvijayak/IMH/SPEC/23WW44_2/conman_23WW44_2/spec/paruboxspk_spec_updated.csv'
#golden1_path = '/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/FABRIC/23WW42_4/paruboxspk_UFI_spec.csv'
inputs = args.parse_args()
golden1_path = inputs.gcsv
file1_path = inputs.ispec
tag = inputs.tag
output_path = inputs.ospec

if output_path is None:
    output_path = 'output_file.csv'


# Step 2: Read the CSV files into Pandas DataFrames
update_df = pd.read_csv(file1_path, na_values=[], keep_default_na=False)
#update_df = df[(df['FeedthruPort'].fillna('').astype(str).str.strip() == '') | (df['FeedthruPort'].fillna('').astype(str).str.strip() == 'NA')]

golden_df = pd.read_csv(golden1_path)
#print("Golden.csv columns:", golden_df.columns)
#print("Update.csv columns:", update_df.columns)

# Set up logging
#logging.basicConfig(filename="FabOvrd.log", level=logging.ERROR)
#logger = logging.getLogger("FabOvrd")

compiled_patterns = []

with open("FabOvrd.log", "w") as logfile:
    # Step 3: Compile regular expressions for port patterns in golden_df
    #compiled_patterns = [(re.compile('.*' + str(pattern)), row) for pattern, row in zip(golden_df['Port-Regex'], golden_df.itertuples(index=False))]
    for index, row in golden_df.iterrows():
        if not str(row).strip() or str(row).startswith("#") or str(row['Port-Regex']) == "nan":
            continue
        port_regex = row['Port-Regex']
        #print (port_regex)
        try:
            compiled_pattern = re.compile('.*' + str(port_regex))
            compiled_patterns.append((compiled_pattern, row))
            logfile.write(f"[INFO]: valid regular expression: {port_regex}\n")

        except re.error:
            # Handle the invalid regular expression
            logfile.write(f"[ERROR]: Invalid regular expression: {port_regex}\n")


    for index, row in update_df.iterrows():
        #if not str(row).strip() or str(row).startswith("#"):
            #logfile.write(f"[INFO]:SKIPPED LINE:SPEC:{row}\n\n")
            #continue
        if (str(row['FeedthruPort']) != "" and str(row['FeedthruPort']) != "NA"):
            continue

        port = row['Port']
        ref_clock = row['RefClock']
        direction = row['Dir']
        last_match = None
        #print (port)

        for pattern, golden_row in compiled_patterns:
            if re.match(pattern, port) and direction == golden_row.Dir:
                if  golden_row.RefClock != ref_clock:
                    logfile.write(f"[WARNING]:Clock {port}: {ref_clock} does not match Clock on {pattern}:{golden_row.RefClock} . It will be overwritten\n")
                last_match = golden_row
                logfile.write(f"[INFO]:MATCH:GOLDEN:{pattern}:SPEC:{port}\n\n")
            #else:
                #logfile.write(f"[INFO]:NO_MATCH:GOLDEN:{pattern}:SPEC:{port}\n\n")
                #set hi = 0
                
                


        if last_match is not None:
            delay_value = float(last_match[3])  # Use the exact column name
            #delay_value = last_match._asdict().get('Delay(ps)')  # Use the exact column name
            #lib_setup_time = last_match._asdict().get('LibSetupTime')
            #clk = last_match._asdict().get('RefClock')
            lib_setup_time = last_match['LibSetupTime']
            clk = last_match['RefClock']

            if pd.notna(delay_value):  # Check if delay_value is not NaN
                if direction == 'out':
                    best_match = delay_value
                elif direction == 'in' and pd.notna(lib_setup_time) and lib_setup_time not in [None, 'NA', '']:
                    best_match = float(delay_value) + float(lib_setup_time)
                else:
                    best_match = delay_value

                # Update the delay column in update_df with the best match
                update_df.at[index, 'Delay(ps)'] = round(best_match, 2)
                update_df.at[index, 'RefClock'] = clk
                update_df.at[index, 'RefClockPin'] = clk
                update_df.at[index, 'RefClkEdge'] = "r"
                if tag is not None:
                    update_df.at[index, 'Status'] = tag


    
# Step 5: Save the updated file1_df to a new CSV file

update_df.to_csv(output_path, index=False)
