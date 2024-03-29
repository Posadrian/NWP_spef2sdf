#!/usr/bin/env python
# Coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import pandas as pd
import argparse
import numpy as np
import logging
import sys
from pathlib import Path
import copy
import os
# ------------------------------------------------------------------------------------
# Author:  eilleenz
# Update:  3/19/2024
# Desc  :  Takes in spec, template, and latency information and generates xlsx.
#
# Notes : Example run command:
#       : python /nfs/site/disks/xpg_dmrhub_0949/scripts/spec_script/spec_templates.py -latency /nfs/site/disks/xpg_dmrhub_0158/pvijayak/IMH/SPEC/23WW51_2/conman_23WW51_3/latency.csv -spec /nfs/site/disks/xpg_dmrhub_0156/git/GOLDEN_SPEC/parscfscmsmem2x_spec.csv -instmap /nfs/site/disks/xpg_dmrhub_0158/pvijayak/IMH/SPEC/23WW51_2/conman_23WW51_3/template_inst_mapping.txt -output output.xlsx
#       : Example run command 2:
#       : python spec_templates.py -latency latency.csv -spec parscfscmsmem2x_spec.csv -instmap template_inst_mapping.csv -output output.xlsx
#       :
#       :
#       : File1 refers to the spec file.
#       : Spec Type = F
#       : Mode = CLK+DATA
#       : Template = Module in file1
#       : Dir = if in file1 it is "in" then "out" , if the direction is "out" you do "in"
#       : Pin = Port in file 1 for every instance in file3
#       : Clock = RefClock in file1
#       : Edge = if "r" in file1 make it "rise" and "f" make it "fall"
#       : Spec  = direction in file1 is "in" --> Delay(ps) - latency
#       : direction in file1 is "out" =--> Delay(ps) + latency
#       : Int Lat = Latency
#       : Cycle = 1.0
#       : everything else is empty
# ------------------------------------------------------------------------------------


def setup_logging(name, log_file):
    # Create a logger with the specified name
    logger = logging.getLogger(name)
    logger.setLevel(logging.DEBUG)  # Set the overall logging level to DEBUG

    # Create a console handler with INFO level
    console_handler = logging.StreamHandler()
    console_handler.setLevel(logging.INFO)

    # Create a file handler with INFO and DEBUG level
    file_handler = logging.FileHandler(log_file)
    file_handler.setLevel(logging.DEBUG)

    # Create a formatter and set it for both handlers
    formatter = logging.Formatter(
        "%(asctime)s - %(levelname)s - %(message)s", datefmt="%Y-%m-%d %H:%M:%S"
    )
    console_handler.setFormatter(formatter)
    file_handler.setFormatter(formatter)

    # Add the handlers to the logger
    logger.addHandler(console_handler)
    logger.addHandler(file_handler)

    return logger

def is_valid_csv_path(file_path):
    # Convert the given path to a Path object
    path = Path(file_path)

    # Check if exists
    if not path.exists():
        logging.error(f"The path '{file_path}' does not exist.")
        return False

    # Check if the path is a file
    if not path.is_file():
        logging.error(f"The path '{file_path}' is not a file.")
        return False

    # # Check if the path is a csv file
    # if not path.suffix.lower() == '.csv':
    #     logging.error(f"The file at '{file_path}' does not have the '.csv' extension.")
    #     return False

    return True


def is_valid_csv_output(file_path):
    # Convert the given path to a Path object
    path = Path(file_path)

    # Check if exists
    if path.exists():
        logging.error(
            f"The path '{file_path}' already exists and would have been overwritten."
        )
        return False

    # Check if the path is a xlsx file
    if not path.suffix.lower() == ".csv":
        logging.error(f"The file at '{file_path}' does not have the '.csv' extension.")
        return False
    return True


def main():
    # Parser and args
    parser = argparse.ArgumentParser(
        description="Script for instance/port of a spec file."
    )
    parser.add_argument(
        "-latency",
        dest="latency_csv",
        required=True,
        help="path to csv with latency information",
    )
    parser.add_argument(
        "-instmap",
        required=True,
        dest="inst_mapping_csv",
        help="path to csv with template information",
    )
    parser.add_argument(
        "-spec",
        required=True,
        dest="spec_csv",
        help="path to csv with spec information",
    )
    parser.add_argument(
        "-output",
        required=True,
        dest="output_filename",
        help="path to output file xlsx",
    )
    args = parser.parse_args()

    # Access the values of the arguments
    latency_csv = args.latency_csv
    inst_mapping_csv = args.inst_mapping_csv
    spec_csv = args.spec_csv
    output_filename = args.output_filename

    output_path = Path(output_filename)
    # Extract the directory path from the given output path
    directory = os.path.dirname(output_path)

    # Create the directory path if it doesn't exist
    if directory:
        os.makedirs(directory, exist_ok=True)

    logger_name = "custom_logger"
    custom_logger = setup_logging(logger_name, output_path.with_suffix(".txt"))

    input_files = [latency_csv, inst_mapping_csv, spec_csv]
    # Check that input files exist and is csv
    for file_path in input_files:
        if not is_valid_csv_path(file_path):
            sys.exit()
    # Check that selected output name is valid and xlsx
    if not is_valid_csv_output(output_filename):
        sys.exit()

    ## Reading in files
    custom_logger.info("Reading provided input files.")
    try:
        inst_mapping_df = pd.read_csv(inst_mapping_csv, engine="python")
        latency_df = pd.read_csv(
            latency_csv, names=["clk_name", "latency"], engine="python"
        )
        spec_in_df = pd.read_csv(spec_csv, engine="python")
    except Exception as e:
        custom_logger.error(f"There was an error reading in the provided files. Err: {e}")
        sys.exit()

    # Check that spec file has these columns: Module, Dir, RefClock, RefClkEdge
    spec_req_cols = set(["Module", "Dir", "RefClock", "RefClkEdge"])
    if not spec_req_cols.issubset(set(spec_in_df.columns)):
        custom_logger.error(
            f"Script requires all these columns in the spec file: {spec_req_cols}"
        )
        sys.exit()
    # Check that latency file has these columns: 'clk_name', 'latency'
    latency_req_cols = set(["clk_name", "latency"])
    if not latency_req_cols.issubset(set(latency_df.columns)):
        custom_logger.error(
            f"Script requires these columns in the latency file: {latency_req_cols}"
        )
        sys.exit()

    # Check that latency clocks are all unique
    available_latency_clks = list(latency_df["clk_name"])

    if not len(available_latency_clks) == len(set(available_latency_clks)):
        custom_logger.error("The provided latency file needs to have unique clock names.")
        sys.exit()

    custom_logger.info("Reading input files success and passed checks.")

    ## Creating output
    out_df = pd.DataFrame(
        columns=[
            "#Spec Type",
            "Mode",
            "Template",
            "Dir",
            "Pin",
            "Clock",
            "Edge",
            "Spec",
            "Ext Lat",
            "Ext Lat Target",
            "Int Lat",
            "Int Lat Target",
            "DP",
            "Manual Adj",
            "Input Driver",
            "Output Load",
            "Cycles",
            "OnlyPortMCP",
        ]
    )
    ## setup latency dataframe by reindexing, to allow finding by clock name
    latency_setindex_df = latency_df.set_index("clk_name")

    progress_count = int(len(spec_in_df.index) / 10)
    missing_refclks = []
    rows = []
    ## looping through (slow...)
    for idx, in_row in spec_in_df.iterrows():
        if idx % progress_count == 0:  # simple progress tracker 10%-ish
            custom_logger.info(f"Progress: {idx}/{len(spec_in_df)} from spec file.")
        row = {
            "#Spec Type": "F",
            "Mode": "CLK+DATA",
            "Template": in_row["Module"],
            "Dir": "in" if in_row["Dir"] == "out" else "out",
            "Clock": in_row["RefClock"],
            "Edge": "rise" if in_row["RefClkEdge"] == "r" else "fall",
            "Cycles": 1.0  if in_row['RefClkEdge'] == "r" else 0.5,
        }
        port = in_row["Port"]
        instances = list(
            inst_mapping_df.loc[inst_mapping_df["Template"] == in_row["Module"]][
                "#Instance"
            ]
        )
        delay_ps = in_row["Delay(ps)"]

        if (
            not in_row.isna()["RefClock"]
            and in_row["RefClock"] in available_latency_clks
        ):
            latency = latency_setindex_df.loc[in_row["RefClock"]].iloc[0]
            row["Int Lat"] = latency
            row["Spec"] = (
                delay_ps - latency if in_row["Dir"] == "in" else delay_ps + latency
            )
        else:
            if not in_row.isna()["RefClock"]:
                missing_refclks.append(f"{in_row['RefClock']}, spec file index {idx}")
            row["Int Lat"] = 0
            row["Spec"] = delay_ps
        for instance in instances:
            # Creating new instance/port names. Extremely slow at this point
            row["Pin"] = instance + "/" + port
            # Making sure that all columns have a value, otherwise .loc errors
            for col in out_df.columns:
                if col not in row:
                    row[col] = np.nan
            rows.append(copy.deepcopy(row))
    out_df = pd.DataFrame(rows)
    desired_order = [
            "#Spec Type",
            "Mode",
            "Template",
            "Dir",
            "Pin",
            "Clock",
            "Edge",
            "Spec",
            "Ext Lat",
            "Ext Lat Target",
            "Int Lat",
            "Int Lat Target",
            "DP",
            "Manual Adj",
            "Input Driver",
            "Output Load",
            "Cycles",
            "OnlyPortMCP",
        ]
    out_df = out_df.reindex(columns=desired_order)


    # Export to excel
    out_df.to_csv(output_path, index=False)
    s = "\n".join(missing_refclks)
    custom_logger.info(
        f"These RefClocks were not found in the latency file and 0 was used for the latency: \n{s}"
    )
    custom_logger.info(
        f"Finished writing {len(out_df)} lines to file: {output_path.resolve()}"
    )
    custom_logger.info(
        f"Wrote logs & the missing refclks to file: {output_path.with_suffix('.txt')}"
    )


if __name__ == "__main__":
    # If no arguments are provided, display the help message
    if len(sys.argv) == 1:
        sys.argv.append("--help")
    main()
