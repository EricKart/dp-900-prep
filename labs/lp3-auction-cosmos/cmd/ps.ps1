# PowerShell version. Same steps, same order, as bash.sh
# @@ vars
$RG = "rg-dp900-auction"
$LOCATION = "centralindia"
$ACCOUNT = "auction-$(Get-Random -Maximum 999999999)"

# @@ create
az group create --name $RG --location $LOCATION --output table
az cosmosdb create --name $ACCOUNT --resource-group $RG --locations regionName=$LOCATION `
  --enable-free-tier true --query name --output tsv
az cosmosdb sql database create --account-name $ACCOUNT --resource-group $RG --name Auction --query name --output tsv
az cosmosdb sql container create --account-name $ACCOUNT --resource-group $RG --database-name Auction `
  --name Players --partition-key-path "/role" --throughput 400 --query name --output tsv

# @@ upload
Write-Output "https://portal.azure.com"

# @@ query
Get-Content queries.sql

# @@ cleanup
az group delete --name $RG --yes
az group exists --name $RG
