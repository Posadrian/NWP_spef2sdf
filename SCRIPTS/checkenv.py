#!/usr/intel/bin/python3.7.4
import UsrIntel.R1
import os
import sys

# Checking for environment variables
required_vars = ['block', 'ward','build_dir']
missing_vars = [var for var in required_vars if var not in os.environ]

# Exit with an error status if any variables are missing
if missing_vars:
    print(f"Error: Missing environment variables: {', '.join(missing_vars)}")
    sys.exit(1)

# Continue with your script if all variables are present
print("All required environment variables are set.")

