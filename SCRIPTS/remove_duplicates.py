#!/usr/bin/env python
# coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import csv
import sys

def remove_duplicates(input_filename, output_filename):
    # Read the CSV file
    with open(input_filename, newline='') as infile:
        reader = csv.reader(infile)
        rows = list(reader)

    # Use a dictionary to track the best row for each unique combination of col 2 and col 6
    best_rows = {}
    for row in rows:
        if (row[9] == "" or row[9] == "NA"):
            # Assuming zero-based column indices - Clocked
            key = (row[1], row[6], row[7])  # This is columns 2(port) and 6(clock) and 7(edge) 
        else :
            # FT
            key = (row[1],row[9])
            
        # If the key is not in the dictionary or the current row's column 5 value is larger, update the dictionary
        if key not in best_rows or float(row[5]) > float(best_rows[key][5]) :  # float is used assuming column 5 is numeric
            best_rows[key] = row
                
            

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
