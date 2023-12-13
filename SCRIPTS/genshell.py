#!/usr/intel/bin/python3.7.4
import UsrIntel.R1
import os
import sys

def process_file(input_file):
    base_name = os.path.basename(input_file)
    output_file = base_name + '.shell'

    with open(input_file, 'r') as infile, open(output_file, 'w') as outfile:
        for line in infile:
            if line.startswith('wire'):
                break
            outfile.write(line)
        outfile.write('endmodule\n')

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python script_name.py <input_file>")
        sys.exit(1)

    input_file = sys.argv[1]
    process_file(input_file)

