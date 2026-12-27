$execute if score #mb_order mb matches 1.. run tag @a[tag=mb_live,tag=mb_batch,scores={mb_order=$(source)},limit=1] add mb_source
$execute unless entity @a[tag=mb_live,tag=mb_batch,scores={mb_order=$(index)},limit=1] run return run scoreboard players set #mb_ok mb 0
$execute as @a[tag=mb_live,tag=mb_batch,scores={mb_order=$(index)},limit=1] run function minecraft_but:modes/inventory_swap/commit
tag @a[tag=mb_source] remove mb_source
