# Star schema, and batch against stream

> Ask business questions of a small star schema, then process the same sensor readings as a batch and as a stream, and see which one catches the fire.  
> Part of [DP-900 Prep](../../README.md) · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)

## What you'll do

- Join one fact table to three dimension tables
- Group a measure by one and two dimensions, then drill down
- Compare a batch result with a 5-minute window

## Before you start

- Python 3.9 or newer. Check with `python3 --version` (on Windows: `python --version`).
- The two files in this lab's [app](app/) folder. Run the commands from inside that folder.

## Cost

Free. Everything runs on your own computer. Want the real services? The Microsoft Learn exercises for [Fabric analytics](https://learn.microsoft.com/en-us/training/modules/examine-components-of-modern-data-warehouse/5-exercise-data-analytics-fabric) use a Fabric trial.

## Steps

### 1. Query the star schema

`FactSales` holds the numbers. The `Dim…` tables hold the words you group by. This is the model behind a Power BI report.

```bash
python3 01_star_schema.py
```

<details><summary>PowerShell</summary>

```powershell
python 01_star_schema.py
```

</details>

### 2. Batch against stream

The batch average looks harmless and comes too late. The window that closes at minute 10 raises the alert.

```bash
python3 02_batch_vs_stream.py
```

<details><summary>PowerShell</summary>

```powershell
python 02_batch_vs_stream.py
```

</details>

## Clean up

There's nothing to delete: both programs work in memory.

```bash
echo "Nothing to clean up"
```

<details><summary>PowerShell</summary>

```powershell
Write-Output "Nothing to clean up"
```

</details>

No files and no Azure resources were created.

## Tested

Both programs were run on 18 Dec 2026 with Python 3.12 on macOS, in Bash. The PowerShell lines are the same two programs and haven't been run on Windows yet.

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)
