# Auction room on Azure Cosmos DB

> Load 24 made-up cricket players into a NoSQL database and query them like a scout. Batters and bowlers have different fields, which is why they fit here and not in one SQL table.  
> Part of [DP-900 Prep](../../README.md) · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)

## What you'll do

- Create a Cosmos DB account with the free tier
- Create a database and a container with a partition key
- Upload 24 JSON documents with different shapes
- Run ten queries and read their cost in request units (RUs)
- Delete everything

## Before you start

- An Azure subscription without another free-tier Cosmos DB account (one is allowed per subscription). No subscription? Use [Try Azure Cosmos DB free](https://cosmos.azure.com/try).
- [players.json](players.json) and [queries.sql](queries.sql) from this folder.
- [Azure Cloud Shell](https://shell.azure.com), or the Azure CLI after `az login`.

## Cost

Free with the free tier: the first 1,000 RU/s and 25 GB each month. This lab uses 400 RU/s and a few kilobytes. If the free tier is already used in your subscription, 400 RU/s is billed by the hour, so clean up.

## Steps

### 1. Set your names

The account name must be unique in all of Azure: lowercase letters, numbers and hyphens.

```bash
RG="rg-dp900-auction"
LOCATION="centralindia"
ACCOUNT="auction-$RANDOM$RANDOM"
```

<details><summary>PowerShell</summary>

```powershell
$RG = "rg-dp900-auction"
$LOCATION = "centralindia"
$ACCOUNT = "auction-$(Get-Random -Maximum 999999999)"
```

</details>

### 2. Create the account, database and container

This is the hierarchy from the lesson: account → database → container. The account takes a few minutes.

```bash
az group create --name "$RG" --location "$LOCATION" --output table
az cosmosdb create --name "$ACCOUNT" --resource-group "$RG" --locations regionName="$LOCATION" \
  --enable-free-tier true --query name --output tsv
az cosmosdb sql database create --account-name "$ACCOUNT" --resource-group "$RG" --name Auction --query name --output tsv
az cosmosdb sql container create --account-name "$ACCOUNT" --resource-group "$RG" --database-name Auction \
  --name Players --partition-key-path "/role" --throughput 400 --query name --output tsv
```

<details><summary>PowerShell</summary>

```powershell
az group create --name $RG --location $LOCATION --output table
az cosmosdb create --name $ACCOUNT --resource-group $RG --locations regionName=$LOCATION `
  --enable-free-tier true --query name --output tsv
az cosmosdb sql database create --account-name $ACCOUNT --resource-group $RG --name Auction --query name --output tsv
az cosmosdb sql container create --account-name $ACCOUNT --resource-group $RG --database-name Auction `
  --name Players --partition-key-path "/role" --throughput 400 --query name --output tsv
```

</details>

### 3. Upload the players

In the portal, open your account → **Data Explorer** → **Auction** → **Players** → **Items** → **Upload Item**, and choose `players.json`. You should see 24 items. Open a batter and a bowler, and compare their fields.

```bash
echo "https://portal.azure.com"
```

<details><summary>PowerShell</summary>

```powershell
Write-Output "https://portal.azure.com"
```

</details>

### 4. Run the queries

Choose **New SQL Query** and run the queries in [queries.sql](queries.sql) one at a time. After each one, open **Query Stats** and note the request charge. Then add `AND c.role = "Bowler"` to Q02: with the partition key in the filter, Cosmos DB needs to look in only one partition.

```bash
cat queries.sql
```

<details><summary>PowerShell</summary>

```powershell
Get-Content queries.sql
```

</details>

## Clean up

Delete the group. This also frees your one free-tier account for next time.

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

The portal route and the queries were tested live in November 2026. The set-up **commands** were checked against the Azure CLI help, but haven't been run live yet. Please [report](../../CONTRIBUTING.md) anything that fails.

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)
