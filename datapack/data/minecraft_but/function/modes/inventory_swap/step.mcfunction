execute if score #mb_ok mb matches 0 run return 0
execute store result storage minecraft_but:args index int 1 run scoreboard players get #mb_order mb
scoreboard players remove #mb_order mb 1
execute store result storage minecraft_but:args source int 1 run scoreboard players get #mb_order mb
function minecraft_but:modes/inventory_swap/select with storage minecraft_but:args
