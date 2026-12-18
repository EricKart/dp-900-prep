# PowerShell version. Same steps, same order, as bash.sh
# @@ formats
python -m pip install pyarrow
python 01_formats.py

# @@ acid
python 02_acid.py

# @@ cleanup
Remove-Item orders.csv, orders.json, orders.parquet -ErrorAction SilentlyContinue
