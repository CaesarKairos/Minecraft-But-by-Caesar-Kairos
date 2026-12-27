execute unless data entity @s Pos[2] run return run scoreboard players set #mb_ok mb 0
execute unless data entity @s Rotation[1] run return run scoreboard players set #mb_ok mb 0
$data modify storage minecraft_but:round record.p$(id).x set string entity @s Pos[0] 0 -1
$data modify storage minecraft_but:round record.p$(id).y set string entity @s Pos[1] 0 -1
$data modify storage minecraft_but:round record.p$(id).z set string entity @s Pos[2] 0 -1
$data modify storage minecraft_but:round record.p$(id).a set from entity @s Rotation[0]
$data modify storage minecraft_but:round record.p$(id).b set from entity @s Rotation[1]
$execute store success score #mb_valid mb run function minecraft_but:modes/position_swap/validate with storage minecraft_but:round record.p$(id)
execute if score #mb_valid mb matches 0 run scoreboard players set #mb_ok mb 0
