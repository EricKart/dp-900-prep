-- @Q01
SELECT * FROM c
-- @Q02
SELECT c.name, c.role, c.basePriceLakh
FROM c
WHERE c.status = "Unsold"
ORDER BY c.basePriceLakh DESC
-- @Q03
SELECT c.name, c.country, c.batting.strikeRate
FROM c
WHERE c.batting.strikeRate >= 160
ORDER BY c.batting.strikeRate DESC
-- @Q04
SELECT c.name, c.bowling.economy, c.basePriceLakh
FROM c
WHERE c.status = "Unsold"
  AND c.bowling.economy < 7.5
  AND c.basePriceLakh <= 200
-- @Q05
SELECT c.name, c.role,
       IS_DEFINED(c.batting) AS bats,
       IS_DEFINED(c.bowling) AS bowls,
       IS_DEFINED(c.keeping) AS keeps
FROM c
WHERE c.overseas = true
-- @Q06
SELECT c.name, c.role, c.tags
FROM c
WHERE ARRAY_CONTAINS(c.tags, "death-overs")
-- @Q07
SELECT VALUE COUNT(1)
FROM c
WHERE c.status = "Unsold"
-- @Q08
SELECT c.soldTo AS team,
       COUNT(1) AS players,
       SUM(c.soldPriceLakh) AS spentLakh
FROM c
WHERE c.status = "Sold"
GROUP BY c.soldTo
-- @Q09
SELECT c.name, c.bowling.wickets
FROM c
WHERE c.role = "Bowler"
ORDER BY c.bowling.wickets DESC
-- @Q10
SELECT c.name, c.variations, c.impactPlayer
FROM c
WHERE IS_DEFINED(c.variations)
