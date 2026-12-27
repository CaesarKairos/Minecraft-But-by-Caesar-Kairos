$data modify storage minecraft_but:round record.p$(id).items set from entity @s Inventory
$execute if data entity @s equipment run data modify storage minecraft_but:round record.p$(id).equipment set from entity @s equipment
$execute unless data storage minecraft_but:round record.p$(id).items run scoreboard players set #mb_ok mb 0
