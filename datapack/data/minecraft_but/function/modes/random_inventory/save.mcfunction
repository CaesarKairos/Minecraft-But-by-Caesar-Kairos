$execute if data storage minecraft_but:round record.p$(id) run return run scoreboard players set #mb_ok mb 0
$data modify storage minecraft_but:round record.p$(id).uuid set from entity @s UUID
function minecraft_but:modes/inventory_swap/save with storage minecraft_but:args
