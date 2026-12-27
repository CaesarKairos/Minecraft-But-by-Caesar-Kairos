$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:0b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:0b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:0b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:0b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:0b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:0b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:0b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:0b}] store success score #mb_ok mb run item replace entity @s hotbar.0 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:0b}] store success score #mb_ok mb run item replace entity @s hotbar.0 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:1b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:1b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:1b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:1b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:1b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:1b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:1b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:1b}] store success score #mb_ok mb run item replace entity @s hotbar.1 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:1b}] store success score #mb_ok mb run item replace entity @s hotbar.1 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:2b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:2b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:2b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:2b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:2b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:2b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:2b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:2b}] store success score #mb_ok mb run item replace entity @s hotbar.2 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:2b}] store success score #mb_ok mb run item replace entity @s hotbar.2 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:3b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:3b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:3b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:3b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:3b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:3b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:3b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:3b}] store success score #mb_ok mb run item replace entity @s hotbar.3 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:3b}] store success score #mb_ok mb run item replace entity @s hotbar.3 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:4b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:4b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:4b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:4b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:4b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:4b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:4b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:4b}] store success score #mb_ok mb run item replace entity @s hotbar.4 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:4b}] store success score #mb_ok mb run item replace entity @s hotbar.4 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:5b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:5b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:5b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:5b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:5b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:5b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:5b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:5b}] store success score #mb_ok mb run item replace entity @s hotbar.5 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:5b}] store success score #mb_ok mb run item replace entity @s hotbar.5 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:6b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:6b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:6b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:6b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:6b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:6b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:6b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:6b}] store success score #mb_ok mb run item replace entity @s hotbar.6 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:6b}] store success score #mb_ok mb run item replace entity @s hotbar.6 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:7b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:7b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:7b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:7b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:7b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:7b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:7b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:7b}] store success score #mb_ok mb run item replace entity @s hotbar.7 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:7b}] store success score #mb_ok mb run item replace entity @s hotbar.7 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:8b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:8b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:8b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:8b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:8b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:8b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:8b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:8b}] store success score #mb_ok mb run item replace entity @s hotbar.8 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:8b}] store success score #mb_ok mb run item replace entity @s hotbar.8 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:9b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:9b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:9b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:9b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:9b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:9b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:9b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:9b}] store success score #mb_ok mb run item replace entity @s inventory.0 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:9b}] store success score #mb_ok mb run item replace entity @s inventory.0 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:10b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:10b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:10b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:10b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:10b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:10b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:10b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:10b}] store success score #mb_ok mb run item replace entity @s inventory.1 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:10b}] store success score #mb_ok mb run item replace entity @s inventory.1 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:11b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:11b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:11b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:11b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:11b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:11b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:11b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:11b}] store success score #mb_ok mb run item replace entity @s inventory.2 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:11b}] store success score #mb_ok mb run item replace entity @s inventory.2 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:12b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:12b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:12b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:12b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:12b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:12b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:12b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:12b}] store success score #mb_ok mb run item replace entity @s inventory.3 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:12b}] store success score #mb_ok mb run item replace entity @s inventory.3 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:13b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:13b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:13b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:13b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:13b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:13b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:13b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:13b}] store success score #mb_ok mb run item replace entity @s inventory.4 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:13b}] store success score #mb_ok mb run item replace entity @s inventory.4 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:14b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:14b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:14b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:14b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:14b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:14b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:14b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:14b}] store success score #mb_ok mb run item replace entity @s inventory.5 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:14b}] store success score #mb_ok mb run item replace entity @s inventory.5 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:15b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:15b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:15b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:15b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:15b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:15b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:15b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:15b}] store success score #mb_ok mb run item replace entity @s inventory.6 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:15b}] store success score #mb_ok mb run item replace entity @s inventory.6 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:16b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:16b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:16b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:16b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:16b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:16b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:16b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:16b}] store success score #mb_ok mb run item replace entity @s inventory.7 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:16b}] store success score #mb_ok mb run item replace entity @s inventory.7 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:17b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:17b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:17b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:17b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:17b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:17b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:17b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:17b}] store success score #mb_ok mb run item replace entity @s inventory.8 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:17b}] store success score #mb_ok mb run item replace entity @s inventory.8 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:18b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:18b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:18b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:18b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:18b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:18b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:18b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:18b}] store success score #mb_ok mb run item replace entity @s inventory.9 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:18b}] store success score #mb_ok mb run item replace entity @s inventory.9 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:19b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:19b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:19b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:19b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:19b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:19b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:19b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:19b}] store success score #mb_ok mb run item replace entity @s inventory.10 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:19b}] store success score #mb_ok mb run item replace entity @s inventory.10 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:20b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:20b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:20b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:20b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:20b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:20b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:20b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:20b}] store success score #mb_ok mb run item replace entity @s inventory.11 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:20b}] store success score #mb_ok mb run item replace entity @s inventory.11 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:21b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:21b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:21b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:21b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:21b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:21b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:21b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:21b}] store success score #mb_ok mb run item replace entity @s inventory.12 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:21b}] store success score #mb_ok mb run item replace entity @s inventory.12 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:22b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:22b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:22b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:22b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:22b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:22b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:22b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:22b}] store success score #mb_ok mb run item replace entity @s inventory.13 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:22b}] store success score #mb_ok mb run item replace entity @s inventory.13 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:23b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:23b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:23b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:23b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:23b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:23b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:23b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:23b}] store success score #mb_ok mb run item replace entity @s inventory.14 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:23b}] store success score #mb_ok mb run item replace entity @s inventory.14 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:24b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:24b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:24b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:24b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:24b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:24b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:24b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:24b}] store success score #mb_ok mb run item replace entity @s inventory.15 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:24b}] store success score #mb_ok mb run item replace entity @s inventory.15 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:25b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:25b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:25b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:25b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:25b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:25b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:25b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:25b}] store success score #mb_ok mb run item replace entity @s inventory.16 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:25b}] store success score #mb_ok mb run item replace entity @s inventory.16 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:26b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:26b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:26b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:26b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:26b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:26b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:26b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:26b}] store success score #mb_ok mb run item replace entity @s inventory.17 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:26b}] store success score #mb_ok mb run item replace entity @s inventory.17 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:27b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:27b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:27b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:27b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:27b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:27b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:27b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:27b}] store success score #mb_ok mb run item replace entity @s inventory.18 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:27b}] store success score #mb_ok mb run item replace entity @s inventory.18 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:28b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:28b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:28b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:28b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:28b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:28b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:28b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:28b}] store success score #mb_ok mb run item replace entity @s inventory.19 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:28b}] store success score #mb_ok mb run item replace entity @s inventory.19 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:29b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:29b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:29b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:29b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:29b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:29b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:29b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:29b}] store success score #mb_ok mb run item replace entity @s inventory.20 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:29b}] store success score #mb_ok mb run item replace entity @s inventory.20 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:30b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:30b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:30b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:30b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:30b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:30b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:30b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:30b}] store success score #mb_ok mb run item replace entity @s inventory.21 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:30b}] store success score #mb_ok mb run item replace entity @s inventory.21 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:31b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:31b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:31b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:31b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:31b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:31b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:31b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:31b}] store success score #mb_ok mb run item replace entity @s inventory.22 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:31b}] store success score #mb_ok mb run item replace entity @s inventory.22 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:32b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:32b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:32b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:32b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:32b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:32b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:32b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:32b}] store success score #mb_ok mb run item replace entity @s inventory.23 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:32b}] store success score #mb_ok mb run item replace entity @s inventory.23 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:33b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:33b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:33b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:33b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:33b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:33b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:33b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:33b}] store success score #mb_ok mb run item replace entity @s inventory.24 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:33b}] store success score #mb_ok mb run item replace entity @s inventory.24 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:34b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:34b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:34b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:34b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:34b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:34b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:34b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:34b}] store success score #mb_ok mb run item replace entity @s inventory.25 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:34b}] store success score #mb_ok mb run item replace entity @s inventory.25 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:35b}] run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).items[{Slot:35b}]
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:35b}] run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).items[{Slot:35b}]
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:35b}] unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:35b}] store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:35b}] if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).items[{Slot:35b}] store success score #mb_ok mb run item replace entity @s inventory.26 from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).items[{Slot:35b}] store success score #mb_ok mb run item replace entity @s inventory.26 with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.feet run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).equipment.feet
$execute if data storage minecraft_but:round record.p$(donor).equipment.feet run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).equipment.feet
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).equipment.feet unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.feet store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).equipment.feet if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.feet store success score #mb_ok mb run item replace entity @s armor.feet from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).equipment.feet store success score #mb_ok mb run item replace entity @s armor.feet with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.legs run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).equipment.legs
$execute if data storage minecraft_but:round record.p$(donor).equipment.legs run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).equipment.legs
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).equipment.legs unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.legs store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).equipment.legs if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.legs store success score #mb_ok mb run item replace entity @s armor.legs from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).equipment.legs store success score #mb_ok mb run item replace entity @s armor.legs with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.chest run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).equipment.chest
$execute if data storage minecraft_but:round record.p$(donor).equipment.chest run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).equipment.chest
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).equipment.chest unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.chest store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).equipment.chest if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.chest store success score #mb_ok mb run item replace entity @s armor.chest from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).equipment.chest store success score #mb_ok mb run item replace entity @s armor.chest with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.head run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).equipment.head
$execute if data storage minecraft_but:round record.p$(donor).equipment.head run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).equipment.head
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).equipment.head unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.head store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).equipment.head if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.head store success score #mb_ok mb run item replace entity @s armor.head from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).equipment.head store success score #mb_ok mb run item replace entity @s armor.head with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.offhand run data modify entity @e[type=item_display,tag=mb_buffer,limit=1] item set from storage minecraft_but:round record.p$(donor).equipment.offhand
$execute if data storage minecraft_but:round record.p$(donor).equipment.offhand run data modify storage minecraft_but:round expected set from storage minecraft_but:round record.p$(donor).equipment.offhand
data remove storage minecraft_but:round expected.Slot
$execute if data storage minecraft_but:round record.p$(donor).equipment.offhand unless data entity @e[type=item_display,tag=mb_buffer,limit=1] item run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.offhand store success score #mb_changed mb run data modify storage minecraft_but:round expected set from entity @e[type=item_display,tag=mb_buffer,limit=1] item
$execute if data storage minecraft_but:round record.p$(donor).equipment.offhand if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0
$execute if data storage minecraft_but:round record.p$(donor).equipment.offhand store success score #mb_ok mb run item replace entity @s weapon.offhand from entity @e[type=item_display,tag=mb_buffer,limit=1] contents
$execute unless data storage minecraft_but:round record.p$(donor).equipment.offhand store success score #mb_ok mb run item replace entity @s weapon.offhand with minecraft:air
execute if score #mb_ok mb matches 0 run return 0
data remove storage minecraft_but:round expected
