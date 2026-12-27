execute as @a[tag=mb_live,tag=mb_batch] run function minecraft_but:modes/inventory_swap/step
execute unless score #mb_order mb matches 0 run scoreboard players set #mb_ok mb 0
tag @a[tag=mb_source] remove mb_source
data remove storage minecraft_but:args index
data remove storage minecraft_but:args source
