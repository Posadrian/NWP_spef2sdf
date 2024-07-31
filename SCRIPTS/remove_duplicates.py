#!/usr/bin/env python
# coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import csv
import sys
import re


def remove_duplicates(input_filename, output_filename):
    # Read the CSV file
    with open(input_filename, newline='') as infile:
        reader = csv.reader(infile)
        rows = list(reader)

    # Use a dictionary to track the best row for each unique combination of col 2 and col 6
    best_rows = {}
    port_rows = {}
    for row in rows:
        key1 = ""
        key2 = ""
        key_to_check = ""
        port = row[1]
        isft = 0

        
        if (row[9] == "" or row[9] == "NA"):
            # Assuming zero-based column indices - Clocked
            key = (row[1], row[6], row[7])  # This is columns 2(port) and 6(clock) and 7(edge)
            if (row[6] != "default_clk"):
                key1 = (row[1], "default_clk", "r")
                key2 = (row[1], "default_clk", "f")
            else:
                if (port in port_rows):
                    print(f"skipping {row}")
                    continue

                
            
                
        else :
            # FT
            key = (row[1],row[9])
            isft = 1

        if not row or row[0].startswith('#'):
            best_rows[key] = row
            continue
            
        # If the key is not in the dictionary or the current row's column 5 value is larger, update the dictionary
        if key not in best_rows or float(row[5]) > float(best_rows[key][5]):  # float is used assuming column 5 is numeric
            best_rows[key] = row
            if (isft == 0 ):
                port_rows[port] = row
            if key1 in best_rows:
                val = best_rows.pop(key1)
                port_rows.pop(port)
                print(f"removed {val}")
            elif key2 in best_rows:
                val = best_rows.pop(key2)
                port_rows.pop(port)
                print(f"removed {val}")
                
                
            

    # Write the cleaned CSV file
    with open(output_filename, 'w', newline='') as outfile:
        writer = csv.writer(outfile)
        writer.writerows(best_rows.values())

if __name__ == '__main__':
    if len(sys.argv) < 3:
        print("Usage: python script_name.py input_filename output_filename")
        sys.exit(1)

    input_file = sys.argv[1]
    output_file = sys.argv[2]

    remove_duplicates(input_file, output_file)
