#!/usr/bin/env python
# coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import csv
import sys
import pandas as pd
import os
import re
import argparse

args = argparse.ArgumentParser(
        prog = 'IOCInvSpec.py',
        description = 'Inverting IOC spec ')
#args.add_argument('-dioc', '--vrf_csv', action='store')
args.add_argument('-gclk', action='store' , type=str , help = 'required input : golden clock override')
args.add_argument('-gft' , action='store' , type=str , help = 'required input : golden ft override')
args.add_argument('-dspec' , action='store' , type=str , help = 'required input : spec csv input directory')

inputs = args.parse_args()
directory_path = inputs.dspec
gclk = inputs.gclk
gft = inputs.gft

if (directory_path is None) or (os.path.isdir(directory_path) is False):
    print('Correct speccsv directory information need \n')
    exit()


if (gclk is None) or (os.path.isfile(gclk) is False) or (gft is None) or (os.path.isfile(gft) is False):
    print('Correct golden files information need \n')
    exit()
    
    
# Step 1: Read the CSV files
#need_update_df = pd.read_csv('need_update.csv',na_values='NA', keep_default_na=False)
#golden_clk_df = pd.read_csv('golden_clk.csv')
#golden_ft_df = pd.read_csv('golden_ft.csv')
#dio_df = pd.read_csv('dio.csv')
golden_clk_df = pd.read_csv(gclk)
golden_ft_df = pd.read_csv(gft)

# Step 2: Initialize dictionaries to store data
golden_ft_data = {}
golden_clk_data = {}
dio_data = {}
#status_list = ['DE_REQ', 'STO_UPD', 'CRIT_FRZ']
status_list = ['STO_UPD', 'CRIT_FRZ']
#directory_path = '/nfs/site/disks/xpg_dmrhub_0158/pvijayak/IMH/SPEC/23WW44_2/conman_23WW44_2/spec/'

for index, row in golden_ft_df.iterrows():
    key = (row['Template'],row['InPort'],row['OutPort'])
    new_value = row['SpecDelay']
    current_value = row['SpecDelay']
    if key in golden_ft_data:
        # If the key exists, pick the lowest delay value
        current_value = golden_ft_data[key]
    golden_ft_data[key] = min(current_value, new_value)


for index, row in golden_clk_df.iterrows():
    key1 = (row['Template'],row['Port'],row['Clock'],row['Edge'])
    new_value = row['SpecDelay']
    current_value = row['SpecDelay']
    if key1 in golden_clk_data:
        # If the key exists, pick the lowest delay value
        current_value = golden_clk_data[key1]
    golden_clk_data[key1] = min(current_value, new_value)



with open("IOCInv.log", "w") as log_file:
    for filename in os.listdir(directory_path):
        if filename.endswith("_spec.csv"):
            file_path = os.path.join(directory_path, filename)
            print(filename)
            log_file.write(f"Parsing {filename} \n")

            # Read the CSV file while specifying "NA" as a non-missing value
            need_update_df = pd.read_csv(file_path, na_values=[], keep_default_na=False)


            # Step 2: Iterate through rows of need_update.csv

            for index, row in need_update_df.iterrows():
                port = row.get('Port')
                ft = row.get('FeedthruPort')
                direction = row.get('Dir')
                clock = row.get('RefClock')
                edge = row.get('RefClkEdge')
                template = row.get('Module')
                status = row.get('Status')
                update = row.get('Update')
                delay = row.get('Delay(ps)')
                log_file.write(f"[INFO]: {port} , {ft} , {direction} , {clock} , {edge} ,{template} , {delay} , {status}\n")


                if not pd.isna('Port') and not pd.isna('FeedthruPort') and ft != "NA" and ft != "":
                    log_file.write(f"[INFO] FT1: {port} , {ft} , {direction} , {delay} , {template} \n")
                    if direction == 'in':
                        in_port = port
                        out_port = ft

                    elif direction == 'out':
                        in_port = ft
                        out_port = port
                        
                    ft_key = (template, in_port, out_port)
                    if ft_key in golden_ft_data and status not in status_list and update != "FRZ":
                        if float(golden_ft_data[ft_key]) != float(delay) :
                            need_update_df.at[index, 'Delay(ps)'] = golden_ft_data[ft_key]
                            if status == "DE_REQ":
                                need_update_df.at[index, 'Status'] = "STO_UPD"
                            log_file.write(f"[INFO] FT1.1: {port} , {ft} , {direction} , {delay} --> {golden_ft_data[ft_key]}, {template} , {status}\n")
                            
                    elif ft_key in golden_ft_data and status in status_list and update != "FRZ":
                        #need_update_df.at[index, 'Delay(ps)'] = golden_ft_data[ft_key]
                        log_file.write(f"[ERROR]FT 1.2 :This port was budgeted even though status is {status}: {port} , {ft} , {direction} ,current delay : {delay} Budgeted delay {golden_ft_data[ft_key]}, {template} \n")
                        
                elif not pd.isna('Port') and not pd.isna('RefClock'):
                    log_file.write(f"[INFO] Flop1: {port} , {ft} , {direction} , {clock} , {edge} , {delay} ,{template} \n")
                    clk_key = (template, port, clock, edge)
                    #log_file.write(f"PV3.2: {clk_key} \n")
                    if clk_key in golden_clk_data and status not in status_list and update != "FRZ":
                        log_file.write(f"[INFO] Flop1.1: {port} , {ft} , {direction} , {clock} , {edge} , {delay}:{golden_clk_data[clk_key]} ,{template} \n")
                        if float(golden_clk_data[clk_key]) != float(delay):
                            need_update_df.at[index, 'Delay(ps)'] = golden_clk_data[clk_key]
                            if status == "DE_REQ":
                                need_update_df.at[index, 'Status'] = "STO_UPD"
                            log_file.write(f"[INFO] Flop1.1: {port} , {ft} , {direction} , {clock} , {delay} --> {golden_clk_data[clk_key]} , {template} , {status}\n")
                    elif clk_key in golden_clk_data and status in status_list and update != "FRZ":
                        log_file.write(f"[ERROR] Flop1.2: This port was budgeted even though status is {status}: {port} , {ft} , {direction} , {clock} , Current delay : {delay} Budgeted Delay {golden_clk_data[clk_key]} , {template} \n")

                else:
                    log_file.write(f"[ERROR]: {index} in {filename} has an issue neither sequential nor FT\n")

                #for key, value in dio_data.items():
                #        template, pattern, clock = key
                #        # Use regex to match port
                #        if re.match(pattern, port):
                #            need_update_df.at[index, Delay] = value
                #            #break  # Stop checking further matches

                    

            # Step 7: Save the updated need_update.csv
            output_filename = f"{filename.split('.')[0]}_updated.csv"
            output_file_path = os.path.join(directory_path, output_filename)

            need_update_df.to_csv(output_file_path, index=False)




