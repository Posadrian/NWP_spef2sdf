#!/usr/intel/bin/python3.10.8
import UsrIntel.R1

import pandas as pd
import os
import os
import sys

# Check if the correct number of arguments are provided
if len(sys.argv) != 3:
    print("Usage: python script.py <input_file_path> <output_file_path>")
    sys.exit(1)

# Get file paths from command-line arguments
input_file_path = sys.argv[1]
output_file_path = sys.argv[2]

# Read the input CSV file into a pandas DataFrame
df = pd.read_csv(input_file_path)

# Extract the partition name from the input file name
partition_name = os.path.basename(input_file_path).split('_UFI_spec.csv')[0]

# Create the output DataFrame with the required columns
output_df = pd.DataFrame({
    'Partition': partition_name,
    'Port-Regex': df['Startpoint'].where(df['Direction'] == 'in', df['Endpoint']),
    'Dir': df['Direction'],
    'Delay(ps)': df['Num of rtl combo Logic'] * 20,
    'RefClock': df['RefClock'],
    'RefClkEdge': df['RefClkEdge'],
    'LibSetupTime': 30  # Assuming this column is empty as it's not specified in the rules
})
#for output ports, besides logic depth , you need add another 50ps clk->, 20ps for rc/buf out
output_df.loc[output_df['Dir'] == 'out', 'Delay(ps)'] += 70
output_df.loc[output_df['Dir'] == 'out', 'LibSetupTime'] -= 30
#for input ports , besides logic depth delay, you need to add 20ps rc/buf  
output_df.loc[output_df['Dir'] == 'in', 'Delay(ps)'] += 20
# Write the output DataFrame to a new CSV file
output_df.to_csv(output_file_path, index=False)

print(f'Output file saved as {output_file_path}')

