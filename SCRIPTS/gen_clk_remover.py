#!/usr/bin/env python
# Coding: utf-8
#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import argparse
import logging
import sys
from pathlib import Path
import pandas as pd
import re
from datetime import datetime

# ------------------------------------------------------------------------------------
# Author:  eilleenz
# Date  :
# Desc  :
#
# Notes : Example run command:
#       : TODO
#       :
#       :
#       :
#       :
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


def arg():
    parser = argparse.ArgumentParser(
        description="Removes rows with generated clocks when the main clock is already there, per module/port.",
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    # Add required arguments
    # parser.add_argument("-s", "--long", dest="destinationvar", required=True, help="help")
    parser.add_argument(
        "-out",
        "--output_path",
        help="Path for output files.",
        default="./outputs",
    )
    parser.add_argument(
        "-clks",
        "--clocks_definition",
        help="tcl file with generated vs master clock definition.",
        required=True,
        default="dmrimh1_clock_params_func.nom.TT_100.tttt.tcl",
    )
    parser.add_argument(
        "-spec",
        "--spec_csv",
        help="CSV file with spec info.",
        required=True,
        default="default_spec.csv",
    )

    # Parse the command line arguments
    args = parser.parse_args()
    return args


def main():
    # generating the list of generated clocks vs original clocks from tcl
    args = arg()
    output_path = Path(args.output_path)
    if not output_path.exists():
        output_path.mkdir(parents=True)
    output_path = output_path.resolve()

    spec_csv = args.spec_csv
    tcl_file = args.clocks_definition

    timestamp = datetime.now().strftime("%Y-%m-%d_%H-%M-%S")
    log_file_name = f"genclk_remover_log_{timestamp}.txt"
    csv = f"genclk_remover_{timestamp}.csv"

    # Set up logging
    logger_name = "custom_logger"
    custom_logger = setup_logging(logger_name, output_path / log_file_name)

    pattern = r'set masterClockCache\((\w+)\) "(.+)"'

    try:
        with open(tcl_file, "r") as input_file:
            f = input_file.read()
        custom_logger.info(f"Successfully read content from {tcl_file}.")
    except Exception:
        custom_logger.error(f"Could not read file {tcl_file}. Exiting.")
        sys.exit()
    matches = re.findall(pattern, f)
    clks = dict(matches)  # generated : original

    if len(clks) == 0:
        custom_logger.error(
            f"Could not find any matches of generated vs master clocks in the file. Regex pattern used: {pattern}"
        )
        sys.exit()
    custom_logger.info(f"Found {len(clks)} pairs of generated vs master clocks.")
    gen_clks = list(clks.keys())

    # split by module, port and then figure out which rows to remove
    try:
        df = pd.read_csv(spec_csv, header=None)
        custom_logger.info(f"Successfully read file {spec_csv} with {len(df)} rows.")
    except Exception as e:
        custom_logger.error(f"Could not read csv file {spec_csv}. Error: {e}")
        sys.exit()

    grouped = df.groupby([0, 1])
    smaller_dataframes = [group for _, group in grouped]

    ids_to_remove = []
    custom_logger.info("Starting identification of generated clocks per subgroup, takes 2-3 min.")
    for subgroup in smaller_dataframes:
        subgroup_clks = list(subgroup[3])
        for c in subgroup_clks:
            if c in gen_clks:
                orig_clk = clks[c]
                if orig_clk in subgroup_clks:
                    # TODO error handling where there's more than 1 to remove
                    # sublists_greater_than_one = [sublist for sublist in ids_to_remove if len(sublist) > 1]
                    ids_to_remove.append(subgroup[subgroup[3] == c].index[0])
                    # TODO potential logic issue - might need to remove the orig clk from the loop when removed

    output = df.drop(ids_to_remove)
    removed = df[df.index.isin(ids_to_remove)]

    custom_logger.info(f"Removed {len(ids_to_remove)} rows from the input spec csv.")
    output.to_csv(output_path / csv)
    custom_logger.info(
        f"Wrote updated spec to file {output_path/csv}, with {len(output)} rows."
    )
    csv = "removed_"+csv
    removed.to_csv(output_path / csv)
    custom_logger.info(
        f"Wrote removed rows to file {output_path/csv}, with {len(removed)} rows."
    )


if __name__ == "__main__":
    # If no arguments are provided, display the help message
    if len(sys.argv) == 1:
        sys.argv.append("--help")
    main()
