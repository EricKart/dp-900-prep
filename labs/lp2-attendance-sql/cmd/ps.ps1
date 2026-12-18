# PowerShell version. Same steps, same order, as bash.sh
# @@ vars
$RG = "rg-dp900-attendance"
$LOCATION = "centralindia"
$SERVER = "sql-attendance-$(Get-Random -Maximum 999999999)"
$SQLPW = Read-Host "Admin password" -MaskInput

# @@ create
az group create --name $RG --location $LOCATION --output table
az sql server create --name $SERVER --resource-group $RG --location $LOCATION `
  --admin-user attendadmin --admin-password $SQLPW --output table
az sql db create --name AttendanceDB --server $SERVER --resource-group $RG `
  --edition GeneralPurpose --family Gen5 --capacity 2 --compute-model Serverless `
  --use-free-limit --free-limit-exhaustion-behavior AutoPause --output table

# @@ open
Write-Output "https://portal.azure.com"

# @@ tables
Get-Content sql/01_create_tables.sql, sql/02_insert_sample_data.sql

# @@ views
Get-Content sql/03_view_attendance.sql, sql/04_view_bunk_calculator.sql, sql/05_proc_logclass.sql

# @@ questions
Get-Content sql/06_questions.sql, sql/08_integrity_tests.sql

# @@ cleanup
az group delete --name $RG --yes
az group exists --name $RG
