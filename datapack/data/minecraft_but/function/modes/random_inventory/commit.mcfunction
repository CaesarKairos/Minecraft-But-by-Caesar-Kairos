execute if score #mb_ok mb matches 0 run return 0
scoreboard players set #mb_written mb 0
execute if score #mb_filter mb matches 0 run execute store result score #mb_written mb run loot replace entity @s hotbar.0 36 loot minecraft_but:random_inventory/full
execute if score #mb_filter mb matches 1 run execute store result score #mb_written mb run loot replace entity @s hotbar.0 36 loot minecraft_but:random_inventory/filtered
execute unless score #mb_written mb matches 36 run return run scoreboard players set #mb_ok mb 0
execute store result score #mb_written mb run data get entity @s Inventory
execute unless score #mb_written mb = #mb_stacks mb run return run scoreboard players set #mb_ok mb 0
item replace entity @s armor.feet with minecraft:air
item replace entity @s armor.legs with minecraft:air
item replace entity @s armor.chest with minecraft:air
item replace entity @s armor.head with minecraft:air
item replace entity @s weapon.offhand with minecraft:air
execute if items entity @s armor.* * run scoreboard players set #mb_ok mb 0
execute if items entity @s weapon.offhand * run scoreboard players set #mb_ok mb 0
