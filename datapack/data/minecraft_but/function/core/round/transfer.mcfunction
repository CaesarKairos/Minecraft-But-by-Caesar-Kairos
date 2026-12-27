execute if score #mb_mode mb matches 4 run return run function minecraft_but:modes/random_inventory/round
scoreboard players set #mb_ok mb 1
execute as @a[tag=mb_live,tag=mb_batch] at @s unless loaded ~ ~ ~ run scoreboard players set #mb_ok mb 0
execute store result score #mb_limit mb run gamerule minecraft:max_command_sequence_length
scoreboard players set #mb_cost mb 44
execute if score #mb_mode mb matches 2 run scoreboard players set #mb_cost mb 110
scoreboard players operation #mb_cost mb *= #mb_batch_size mb
scoreboard players add #mb_cost mb 1600
execute if score #mb_cost mb > #mb_limit mb run scoreboard players set #mb_ok mb 0
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
scoreboard players set #mb_state mb 6
data modify storage minecraft_but:round record set value {}
execute store result storage minecraft_but:round record.session int 1 run scoreboard players get #mb_session mb
execute store result storage minecraft_but:round record.number int 1 run scoreboard players get #mb_round mb
scoreboard players set #mb_previous_id mb 0
scoreboard players set #mb_order mb 0
execute as @a[tag=mb_live,tag=mb_batch,sort=random] run function minecraft_but:core/round/pair
scoreboard players operation @a[tag=mb_live,tag=mb_batch,scores={mb_order=1}] mb_last = #mb_previous_id mb
scoreboard players set #mb_ok mb 1
execute as @a[tag=mb_live,tag=mb_batch] run function minecraft_but:core/round/snapshot
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
execute if score #mb_mode mb matches 2 run function minecraft_but:modes/inventory_swap/prepare
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
execute if score #mb_batching mb matches 1 store result storage minecraft_but:round record.group int 1 run scoreboard players get #mb_group_number mb
data modify storage minecraft_but:round record.writing set value 1b
execute if score #mb_mode mb matches 1 run execute as @a[tag=mb_live,tag=mb_batch] run function minecraft_but:core/round/commit
execute if score #mb_mode mb matches 2 run function minecraft_but:modes/inventory_swap/rotate
execute if score #mb_mode mb matches 2 run kill @e[type=item_display,tag=mb_buffer]
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
data remove storage minecraft_but:round record
data remove storage minecraft_but:args id
data remove storage minecraft_but:args donor
execute if score #mb_batching mb matches 1 run return run function minecraft_but:modes/inventory_swap/groups/complete
tag @a[tag=mb_batch] remove mb_batch
function minecraft_but:core/round/finish
