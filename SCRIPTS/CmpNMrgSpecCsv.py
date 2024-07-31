#!/usr/bin/env python
# coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import csv
import sys
import pandas as pd
import math
import numpy as np
import argparse
import os

def write_difference_to_log(name, col, golden_val, new_val, status, approved_log_file, unapproved_log_file, log_file):
    message = f"Name: {name}, Column: {col} - Golden: {golden_val}, New: {new_val}\n"
    log_file.write(message)
    if status in ["DE_REQ", "STO_UPD", "CRIT_FRZ"] and col != "Status":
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

def update_delay_column(golden_upd_df, new_df):

    new_df.reset_index(drop=True, inplace=True)
    golden_upd_df.reset_index(drop=True, inplace=True)
    stat = ["DE_REQ", "STO_UPD", "CRIT_FRZ"]
    if upd_ft:
        print("-update_ft option is set so FT will be updated")
        for port_val, new_group in new_df.groupby(['Port', 'FeedthruPort']):
            #print(f"{port_val}")
            #if (port_val[1] != "NA" and port_val[1] != "" and port_val in golden_upd_df['Port' , 'FeedthruPort']):
            if (port_val[1] != "NA" and port_val[1] != "" and ((golden_upd_df['Port'] == port_val[0]) & (golden_upd_df['FeedthruPort'] == port_val[1])).any()):
                golden_group = golden_upd_df[(golden_upd_df['Port'] == port_val[0]) & (golden_upd_df['FeedthruPort'] == port_val[1]) & (golden_upd_df['FeedthruPort'] != "") & (golden_upd_df['FeedthruPort'] != "NA") & ~(golden_upd_df['FeedthruPort'].isna())]
                for _, new_row in new_group.iterrows():
                    for _, golden_row in golden_group.iterrows():
                        if golden_row['Status'] in stat:
                            continue
                        #golden_row['Delay(ps)'] = new_row['Delay(ps)']
                        #golden_row['Comment'] = "updated"
                        # Update the 'Delay(ps)' and 'Comment' values
                        #print(f"FT : {port_val} : {new_row['Delay(ps)']} : {golden_row.name}")
                        golden_upd_df.at[golden_row.name, 'Delay(ps)'] = new_row['Delay(ps)']
                        golden_upd_df.at[golden_row.name, 'Status'] = "DE_REQ"
                        golden_upd_df.at[golden_row.name, 'Comment'] = str(golden_upd_df.at[golden_row.name, 'Comment']) + ";updated"


                    
    for port_val, new_group in new_df.groupby(['Port', 'RefClock', 'RefClkEdge', 'FeedthruPort']):
        #print(f"{port_val}")
        if (((port_val[3] != "") & (port_val[3] != "NA")) or port_val[1] == "ck_feedthru" or  "default_clk" in port_val[1] or"fscan" in port_val[1] or "ctfclk_" in port_val[1] or "tclk_25" in port_val[1] or "VCC" in port_val[0] or "vss" in port_val[0] or port_val[1] not in upd_clk):
            continue
        if (((golden_upd_df['Port'] == port_val[0]) & (golden_upd_df['RefClock'] == port_val[1]) & (golden_upd_df['RefClkEdge'] == port_val[2])).any()):
            golden_group = golden_upd_df[(golden_upd_df['Port'] == port_val[0]) & (golden_upd_df['RefClock'] == port_val[1]) & (golden_upd_df['RefClkEdge'] == port_val[2]) & ((golden_upd_df['FeedthruPort'] == "") | (golden_upd_df['FeedthruPort'] == "NA") | (golden_upd_df['FeedthruPort'].isna()))]
            #print(f"NFT1 : {port_val} : {new_row['Delay(ps)']}")

            for _, new_row in new_group.iterrows():
                for _, golden_row in golden_group.iterrows():
                    if golden_row['Status'] in stat:
                        continue
                    #golden_row['Delay(ps)'] = new_row['Delay(ps)']
                    #golden_row['Comment'] = "updated"
                    # Update the 'Delay(ps)' and 'Comment' values
                    #print(f"NFT : {port_val} : {new_row['Delay(ps)']} : {golden_row.name} : {golden_row['FeedthruPort']} : {golden_upd_df.at[golden_row.name, 'FeedthruPort']}")
                    golden_upd_df.at[golden_row.name, 'Delay(ps)'] = new_row['Delay(ps)']
                    golden_upd_df.at[golden_row.name, 'Comment'] = str(golden_upd_df.at[golden_row.name, 'Comment']) + ";updated"
                    golden_upd_df.at[golden_row.name, 'Status'] = "DE_REQ"

        








def compare_and_output(golden_file, new_file):
    # Read CSV files
    #golden_df = pd.read_csv(golden_file, header=0, low_memory=False)
    #new_df = pd.read_csv(new_file, header=0, low_memory=False)
    golden_df = pd.read_csv(golden_file, header=0)
    golden_df.fillna('',inplace=True)
    new_df = pd.read_csv(new_file, header=0)
    new_df.fillna('',inplace=True)
    

    # Find unique entries based on the name column
    ###only_new = new_df[(~new_df['Port'].isin(golden_df['Port'])) | (~new_df['Port'].isin(golden_df['Port']))(~new_df['Port'].isin(golden_df['Port']))]
    #only_new = new_df[~new_df['Port'].isin(golden_df['Port']) | ~new_df['Port' ,'RefClock'].isin(golden_df['Port', 'RefClock'])]
    #only_new = new_df[~(new_df['Port'].isin(golden_df['Port']) | new_df[['Port', 'RefClock']].apply(tuple, axis=1).isin(golden_df[['Port', 'RefClock']].apply(tuple, axis=1)))]
    #only_new = new_df[
    #    ~((new_df['Port'].isin(golden_df['Port'])) | new_df[['Port', 'RefClock']].apply(tuple, axis=1).isin(golden_df[['Port', 'RefClock']].apply(tuple, axis=1)))
    #]
    #only_new = new_df[~((new_df['Port'].isin(golden_df['Port'])) | (new_df[['Port', 'RefClock']].apply(tuple, axis=1).isin(golden_df[['Port', 'RefClock']].apply(tuple, axis=1))))]
    #only_new = new_df[~(new_df['Port'].isin(golden_df['Port']) & new_df[['Port', 'RefClock']].apply(tuple, axis=1).isin(golden_df[['Port', 'RefClock']].apply(tuple, axis=1)) & new_df[['Port', 'FeedthruPort']].apply(tuple, axis=1).isin(golden_df[['Port', 'FeedthruPort']].apply(tuple, axis=1)) & new_df[['Port', 'RefClock', 'RefClkEdge']].apply(tuple, axis=1).isin(golden_df[['Port', 'RefClock', 'RefClkEdge']].apply(tuple, axis=1)))]

    only_new = new_df[~new_df['Port'].isin(golden_df['Port']) |
                  (~new_df[['Port', 'RefClock']].apply(tuple, axis=1)
                   .isin(golden_df[['Port', 'RefClock']].apply(tuple, axis=1)) &
                   (new_df['FeedthruPort'].isin(['NA', '']) | new_df['FeedthruPort'].isna())) |
                  (~new_df[['Port', 'RefClock', 'RefClkEdge']].apply(tuple, axis=1)
                   .isin(golden_df[['Port', 'RefClock', 'RefClkEdge']].apply(tuple, axis=1)) &
                   (new_df['FeedthruPort'].isin(['NA', '']) | new_df['FeedthruPort'].isna())) |
                  ~new_df[['Port', 'FeedthruPort']].apply(tuple, axis=1).isin(golden_df[['Port', 'FeedthruPort']].apply(tuple, axis=1))]


    only_golden = golden_df[~golden_df['Port'].isin(new_df['Port'])]

    # Write unique entries to separate files
    only_new.to_csv('only_new.csv', index=False, header=False)
    only_golden.to_csv('only_golden.csv', index=False, header=False)

    # Convert the 'Status' column to strings
    new_df['Status'] = new_df['Status'].astype(str)
    # Convert the 'Status' column to strings
    golden_df['Status'] = golden_df['Status'].astype(str)

    # Check in new_df
    new_status_check = new_df[(new_df['Status'] == 'DE_REQ') | (new_df['Status'] == 'STO_UPD') | (new_df['Status'] == 'CRIT_FRZ') ]

    # Check in golden_df
    golden_status_check = golden_df[(golden_df['Status'] == 'DE_REQ') | (golden_df['Status'] == 'STO_UPD') | (golden_df['Status'] == 'CRIT_FRZ')]

    # Concatenate the two DataFrames vertically
    concatenated_df = pd.concat([golden_status_check, new_status_check], ignore_index=True)
    print(f"STO_UPD , DE_REQ and CRIT_FRZ entries file : STO_DE_REVIEW_Status.csv")
    concatenated_df.to_csv('STO_DE_REVIEW_Status.csv', index=False)

    
    # Find common entries and compare for differences
    compare_csvs(golden_df, new_df)
    if upd_mrg:
        # Call this function after defining golden_upd_df and new_df
        print (f"-update_delay option is set and so delay will be updated for these clocks\nClock to override delay values : {upd_clk}")
        golden_upd_df = golden_df
        update_delay_column(golden_upd_df, new_df)
        golden_df = golden_upd_df

    # Concantenate the golden and only new
    mrgfn = os.path.basename(golden_file)+"_merged"
    if rm_gld :
        print (f"-remove_only_golden option is set . Removing golden only entry")
        golden_not = golden_df[golden_df['Port'].isin(new_df['Port'])]
        concatenate_gold_new = pd.concat([golden_not, only_new], ignore_index=True)
    else:
        concatenate_gold_new = pd.concat([golden_df, only_new], ignore_index=True)

    concatenate_gold_new.fillna('',inplace=True)

    print(f"Output Merged file is : {mrgfn}")
    concatenate_gold_new.to_csv(mrgfn, index=False)
    #update_delay_column(concatenate_gold_new, new_df)
        



# Make an arg parser
# https://stackoverflow.com/questions/11713006/elegant-command-line-argument-parsing-for-pyqt

if __name__ == "__main__":

    args = argparse.ArgumentParser(
        prog = 'CmpNMrgSpecCsv.p',
        description = 'Usage: python CmpNMrgSpecCsv.py -golden golden_file.csv -new new_file.csv <-remove_only_golden -update_delay -update_clk_list >')
    #args.add_argument('-dioc', '--vrf_csv', action='store')
    args.add_argument('-golden', action='store' , type=str , help = 'Required input : Golden csv file')
    args.add_argument('-new' , action='store' , type=str , help = 'Required input : New CSV file')
    args.add_argument('-remove_only_golden' , action='store_true' , help = 'Optional input : if you want to remove data which is in golden only')
    args.add_argument('-update_delay' , action='store_true' , help = 'Optional input : if you want to update the delay in the merged file from the new file values')
    args.add_argument('-update_ft' , action='store_true' , help = 'Optional input : if you want to update the delay in the merged file from the new file values for the FT ports')
    #args.add_argument('-update_clk_list' , nargs='+', action='store' , type=str , help = 'Optional input : specify the clock ref whose delay value you want to update default : uclk_* , lfclk_* , dficlk_ddr , mccclk_ddr , mctrkclk_ddr , infraclk')
    args.add_argument('-update_clk_list' , nargs='+', help = 'Optional input : specify the clock ref whose delay value you want to update default : uclk_* , lfclk_* , dficlk_ddr , mccclk_ddr , mctrkclk_ddr , infraclk')



    inputs = args.parse_args()
    golden_csv = inputs.golden
    new_csv = inputs.new
    rm_gld = 1 if inputs.remove_only_golden else 0
    upd_mrg = 1 if inputs.update_delay else 0
    upd_ft = 1 if inputs.update_ft else 0
    if inputs.update_clk_list:
        upd_clk = inputs.update_clk_list
    else:
        upd_clk = ["uclk_io", "uclk_mem", "infraclk", "lfclk_1g_pclk",  "lfclk_2g_pclk", "lfclk_1g_mio",  "lfclk_2g_mio", "dficlk_ddr", "mcclk_ddr", "mctrkclk_ddr"]
    compare_and_output(golden_csv, new_csv)

