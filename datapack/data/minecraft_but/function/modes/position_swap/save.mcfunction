execute unless data entity @s Pos[2] run return run scoreboard players set #mb_ok mb 0
execute unless data entity @s Rotation[1] run return run scoreboard players set #mb_ok mb 0
$data modify storage minecraft_but:round record.p$(id).x set from entity @s Pos[0]
$data modify storage minecraft_but:round record.p$(id).y set from entity @s Pos[1]
$data modify storage minecraft_but:round record.p$(id).z set from entity @s Pos[2]
$data modify storage minecraft_but:round record.p$(id).a set from entity @s Rotation[0]
$data modify storage minecraft_but:round record.p$(id).b set from entity @s Rotation[1]
