# Attendance tracker on Azure SQL Database

> Build a real database that tells you your attendance in every subject, and how many classes you can miss before you fall below 75%. You use tables, keys, a view, a stored procedure and an index: most of learning path 2.  
> Part of [DP-900 Prep](../../README.md) · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)

## What you'll do

- Create a free Azure SQL database
- Create two related tables and add sample data
- Build two views and a stored procedure
- Ask five questions, then try to break the rules
- Delete everything

## Before you start

- An Azure subscription that can use the [Azure SQL Database free offer](https://learn.microsoft.com/azure/azure-sql/database/free-offer). "Azure for Students Starter" can't.
- The SQL files in this lab's [sql](sql/) folder.
- [Azure Cloud Shell](https://shell.azure.com), or the Azure CLI after `az login`. You can also create the database in the portal: search for **SQL databases**, choose **Create** and apply the free offer.

## Cost

Free with the free offer: 100,000 vCore seconds, 32 GB of data and 32 GB of backup a month. `AutoPause` means the database stops when the free amount runs out, so it can't start to charge you.

## Steps

### 1. Set your names

The server name must be unique in all of Azure. Choose your own password: at least 8 characters, with three of these: uppercase, lowercase, number, symbol.

```bash
RG="rg-dp900-attendance"
LOCATION="centralindia"
SERVER="sql-attendance-$RANDOM$RANDOM"
printf "Admin password: "; read -r -s SQLPW; echo
```

<details><summary>PowerShell</summary>

```powershell
$RG = "rg-dp900-attendance"
$LOCATION = "centralindia"
$SERVER = "sql-attendance-$(Get-Random -Maximum 999999999)"
$SQLPW = Read-Host "Admin password" -MaskInput
```

</details>

### 2. Create the server and the free database

The logical server holds the sign-in and the firewall. The database holds the data.

```bash
az group create --name "$RG" --location "$LOCATION" --output table
az sql server create --name "$SERVER" --resource-group "$RG" --location "$LOCATION" \
  --admin-user attendadmin --admin-password "$SQLPW" --output table
az sql db create --name AttendanceDB --server "$SERVER" --resource-group "$RG" \
  --edition GeneralPurpose --family Gen5 --capacity 2 --compute-model Serverless \
  --use-free-limit --free-limit-exhaustion-behavior AutoPause --output table
```

<details><summary>PowerShell</summary>

```powershell
az group create --name $RG --location $LOCATION --output table
az sql server create --name $SERVER --resource-group $RG --location $LOCATION `
  --admin-user attendadmin --admin-password $SQLPW --output table
az sql db create --name AttendanceDB --server $SERVER --resource-group $RG `
  --edition GeneralPurpose --family Gen5 --capacity 2 --compute-model Serverless `
  --use-free-limit --free-limit-exhaustion-behavior AutoPause --output table
```

</details>

### 3. Open the query editor

In the portal, open **AttendanceDB** → **Query editor** and sign in as `attendadmin`. The first time, it offers to allow your IP address in the firewall: accept.

```bash
echo "https://portal.azure.com"
```

<details><summary>PowerShell</summary>

```powershell
Write-Output "https://portal.azure.com"
```

</details>

### 4. Create the tables and add data

Paste and run [01_create_tables.sql](sql/01_create_tables.sql), then [02_insert_sample_data.sql](sql/02_insert_sample_data.sql). Find the primary keys, the foreign key and the CHECK rule as you read.

```bash
cat sql/01_create_tables.sql sql/02_insert_sample_data.sql
```

<details><summary>PowerShell</summary>

```powershell
Get-Content sql/01_create_tables.sql, sql/02_insert_sample_data.sql
```

</details>

### 5. Build the views and the procedure

Run files 03, 04 and 05, one at a time. A view is a saved query. A stored procedure is a saved action with parameters. After that, one line records a class: `EXEC LogClass 'Maths', 'P';`

```bash
cat sql/03_view_attendance.sql sql/04_view_bunk_calculator.sql sql/05_proc_logclass.sql
```

<details><summary>PowerShell</summary>

```powershell
Get-Content sql/03_view_attendance.sql, sql/04_view_bunk_calculator.sql, sql/05_proc_logclass.sql
```

</details>

### 6. Ask questions, then break the rules

Run the queries in [06_questions.sql](sql/06_questions.sql). Then run [08_integrity_tests.sql](sql/08_integrity_tests.sql) one statement at a time. Each one **should** fail, because the database enforces its own rules.

```bash
cat sql/06_questions.sql sql/08_integrity_tests.sql
```

<details><summary>PowerShell</summary>

```powershell
Get-Content sql/06_questions.sql, sql/08_integrity_tests.sql
```

</details>

## Clean up

Want to keep using it with your real subjects? Run [09_make_it_yours.sql](sql/09_make_it_yours.sql) and skip this. Otherwise delete the group.

```bash
az group delete --name "$RG" --yes
az group exists --name "$RG"
```

<details><summary>PowerShell</summary>

```powershell
az group delete --name $RG --yes
az group exists --name $RG
```

</details>

The last command should print `false`.

## Tested

The SQL files were run on 18 Dec 2026 on a local SQL Server engine: the tables, data, views and questions work, and all three rule-breaking statements in file 08 fail as they should. One part couldn't be checked there: `LogClass` uses the India time zone to find today's date, and that engine has no time zone support (Azure SQL Database has). The Azure set-up **commands** were checked against the Azure CLI help, but haven't been run live yet. Please [report](../../CONTRIBUTING.md) anything that fails.

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)
