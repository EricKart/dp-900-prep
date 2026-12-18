# shellcheck shell=bash
# @@ formats
python3 -m pip install pyarrow
python3 01_formats.py

# @@ acid
python3 02_acid.py

# @@ cleanup
rm -f orders.csv orders.json orders.parquet
