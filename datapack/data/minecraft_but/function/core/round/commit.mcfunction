execute if score #mb_ok mb matches 0 run return 0
execute store result storage minecraft_but:args donor int 1 run scoreboard players get @s mb_last
execute if score #mb_mode mb matches 1 run function minecraft_but:modes/position_swap/commit with storage minecraft_but:args
execute if score #mb_mode mb matches 2 run function minecraft_but:modes/inventory_swap/commit with storage minecraft_but:args
