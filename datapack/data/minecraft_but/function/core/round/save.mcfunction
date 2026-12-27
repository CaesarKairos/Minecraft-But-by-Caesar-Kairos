$execute if data storage minecraft_but:round record.p$(id) run return run scoreboard players set #mb_ok mb 0
$data modify storage minecraft_but:round record.p$(id) set value {donor:$(donor)}
$execute unless data storage minecraft_but:round record.p$(id) run return run scoreboard players set #mb_ok mb 0
$data modify storage minecraft_but:round record.p$(id).uuid set from entity @s UUID
execute if score #mb_mode mb matches 1 run function minecraft_but:modes/position_swap/save with storage minecraft_but:args
execute if score #mb_mode mb matches 2 run function minecraft_but:modes/inventory_swap/save with storage minecraft_but:args
