# File formats and a safe bank transfer

> Two small Python programs that show what the lesson describes: why Parquet is smaller than JSON, and why a transaction saves your money when the power goes out.  
> Part of [DP-900 Prep](../../README.md) · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)

## What you'll do

- Write the same 50,000 orders as CSV, JSON and Parquet, and compare them
- See that JSON records can have different fields
- Break a bank transfer halfway, with and without a transaction

## Before you start

- Python 3.9 or newer. Check with `python3 --version` (on Windows: `python --version`).
- The two files in this lab's [app](app/) folder. Run the commands from inside that folder.

## Cost

Free. Everything runs on your own computer, with no Azure account.

## Steps

### 1. Compare the file formats

Parquet needs one extra package. Without it the program still runs and skips that part.

```bash
python3 -m pip install pyarrow
python3 01_formats.py
```

<details><summary>PowerShell</summary>

```powershell
python -m pip install pyarrow
python 01_formats.py
```

</details>

### 2. Break a bank transfer

Read the totals. 600 must stay 600. Without a transaction, 200 disappears.

```bash
python3 02_acid.py
```

<details><summary>PowerShell</summary>

```powershell
python 02_acid.py
```

</details>

## Clean up

Delete the files the first program wrote.

```bash
rm -f orders.csv orders.json orders.parquet
```

<details><summary>PowerShell</summary>

```powershell
Remove-Item orders.csv, orders.json, orders.parquet -ErrorAction SilentlyContinue
```

</details>

Nothing else was created.

## Tested

Both programs were run on 18 Dec 2026 with Python 3.12 on macOS, in Bash. Your file sizes should match closely. The PowerShell lines are the same two programs and haven't been run on Windows yet.

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)
