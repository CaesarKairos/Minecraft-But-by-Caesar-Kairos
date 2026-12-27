data modify storage minecraft_but:round verify set value {}
$execute if data storage minecraft_but:round record.p$(donor).items run data modify storage minecraft_but:round verify set from storage minecraft_but:round record.p$(donor).items
execute unless data entity @s Inventory store success score #mb_changed mb run data modify storage minecraft_but:round verify set value {}
execute if data entity @s Inventory store success score #mb_changed mb run data modify storage minecraft_but:round verify set from entity @s Inventory
data remove storage minecraft_but:round verify
execute if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
data modify storage minecraft_but:round verify set value {}
$execute if data storage minecraft_but:round record.p$(donor).equipment run data modify storage minecraft_but:round verify set from storage minecraft_but:round record.p$(donor).equipment
execute unless data entity @s equipment store success score #mb_changed mb run data modify storage minecraft_but:round verify set value {}
execute if data entity @s equipment store success score #mb_changed mb run data modify storage minecraft_but:round verify set from entity @s equipment
data remove storage minecraft_but:round verify
execute if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
