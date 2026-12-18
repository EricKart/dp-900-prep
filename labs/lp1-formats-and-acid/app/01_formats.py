"""One small table in three file formats. Standard library only; Parquet is shown if pyarrow is installed."""
import csv, json, os, random

random.seed(900)
CITIES = ["Delhi", "Mumbai", "Pune", "Chennai"]
rows = [{"order_id": i, "city": random.choice(CITIES), "item": f"Item {i % 50}", "amount": round(random.uniform(50, 5000), 2)}
        for i in range(1, 50001)]

with open("orders.csv", "w", newline="") as f:          # structured: every row has the same fields
    w = csv.DictWriter(f, fieldnames=rows[0])
    w.writeheader()
    w.writerows(rows)

with open("orders.json", "w") as f:                      # semi-structured: the names are repeated in every record
    json.dump(rows, f)

print(f"orders.csv      {os.path.getsize('orders.csv'):>10,} bytes")
print(f"orders.json     {os.path.getsize('orders.json'):>10,} bytes")

# Semi-structured: records in one file can differ. Try that in a CSV.
people = [{"name": "Asha", "phones": ["home", "work"]}, {"name": "Ravi", "email": "ravi@example.com"}]
print("JSON records can have different fields:", [sorted(p) for p in people])

try:
    import pyarrow as pa, pyarrow.parquet as pq
except ImportError:
    print("Parquet: skipped. Run 'python3 -m pip install pyarrow' to see it.")
else:
    pq.write_table(pa.Table.from_pylist(rows), "orders.parquet")
    print(f"orders.parquet  {os.path.getsize('orders.parquet'):>10,} bytes")
    meta = pq.ParquetFile("orders.parquet").metadata.row_group(0)
    size = {meta.column(i).path_in_schema: meta.column(i).total_compressed_size for i in range(meta.num_columns)}
    print(f"To total one column, Parquet reads {size['amount']:,} of {sum(size.values()):,} bytes of column data.")
