scoreboard players set #mb_state mb 6
scoreboard players set #mb_ok mb 1
data modify storage minecraft_but:round record set value {mode:4}
execute store result storage minecraft_but:round record.session int 1 run scoreboard players get #mb_session mb
execute store result storage minecraft_but:round record.round int 1 run scoreboard players get #mb_round mb
execute if score #mb_batching mb matches 1 store result storage minecraft_but:round record.group int 1 run scoreboard players get #mb_group_number mb
execute store result score #mb_limit mb run gamerule minecraft:max_command_sequence_length
scoreboard players set #mb_cost mb 55
scoreboard players operation #mb_cost mb *= #mb_batch_size mb
scoreboard players add #mb_cost mb 500
execute if score #mb_cost mb > #mb_limit mb run scoreboard players set #mb_ok mb 0
execute unless score #mb_stacks mb matches 1..36 run scoreboard players set #mb_ok mb 0
execute unless score #mb_random_count mb matches 0..1 run scoreboard players set #mb_ok mb 0
execute unless score #mb_amount mb matches 1..16 run scoreboard players set #mb_ok mb 0
execute unless score #mb_filter mb matches 0..1 run scoreboard players set #mb_ok mb 0
execute if entity @a[tag=mb_live,tag=!mb_consent] run scoreboard players set #mb_ok mb 0
execute as @a[tag=mb_live] unless score @s mb_session = #mb_session mb run scoreboard players set #mb_ok mb 0
execute if entity @e[type=item_display,tag=mb_probe] run scoreboard players set #mb_ok mb 0
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
scoreboard players set #mb_quantity mb 1
execute if score #mb_random_count mb matches 1 run scoreboard players operation #mb_quantity mb = #mb_amount mb
execute at @a[tag=mb_live,tag=mb_batch,limit=1] run summon minecraft:item_display ~ ~ ~ {Tags:["mb_probe"],view_range:0f}
execute unless entity @e[type=item_display,tag=mb_probe,limit=1] run return run function minecraft_but:core/round/fail
execute if score #mb_filter mb matches 0 run loot replace entity @e[type=item_display,tag=mb_probe,limit=1] contents 1 loot minecraft_but:random_inventory/full
execute if score #mb_filter mb matches 1 run loot replace entity @e[type=item_display,tag=mb_probe,limit=1] contents 1 loot minecraft_but:random_inventory/filtered
execute unless data entity @e[type=item_display,tag=mb_probe,limit=1] item.id run scoreboard players set #mb_ok mb 0
kill @e[type=item_display,tag=mb_probe]
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
execute as @a[tag=mb_live,tag=mb_batch] run function minecraft_but:modes/random_inventory/snapshot
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
data modify storage minecraft_but:round record.writing set value 1b
execute as @a[tag=mb_live,tag=mb_batch] run function minecraft_but:modes/random_inventory/commit
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
data remove storage minecraft_but:round record
data remove storage minecraft_but:args id
title @a[tag=mb_live,tag=mb_batch] title {"text":"NOVOS ITENS!","color":"gold"}
execute if score #mb_sound mb matches 1 run execute as @a[tag=mb_live,tag=mb_batch] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5
execute if score #mb_batching mb matches 1 run return run function minecraft_but:modes/inventory_swap/groups/complete
tag @a[tag=mb_batch] remove mb_batch
function minecraft_but:core/round/finish
