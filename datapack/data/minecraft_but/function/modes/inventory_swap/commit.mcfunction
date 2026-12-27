execute store result storage minecraft_but:args donor int 1 run scoreboard players get @s mb_last
execute if score #mb_order mb matches 1.. unless score @a[tag=mb_source,limit=1] mb_id = @s mb_last run return run scoreboard players set #mb_ok mb 0
execute if score #mb_order mb matches 1.. run function minecraft_but:modes/inventory_swap/copy
execute if score #mb_order mb matches 0 run function minecraft_but:modes/inventory_swap/close with storage minecraft_but:args
function minecraft_but:modes/inventory_swap/verify with storage minecraft_but:args
