execute store result score #mb_count mb if entity @a[tag=mb_live]
execute if score #mb_mode mb matches 1..5 if score #mb_count mb matches ..1 run return run function minecraft_but:core/result
execute if score #mb_mode mb matches 6..7 unless score #mb_count mb = #mb_expected mb run return 0
execute if score #mb_mode mb matches 6..7 if entity @a[tag=mb_live,scores={mb_leave=1..}] run return 0
execute if entity @a[tag=mb_live,scores={mb_quit=1..}] run return 0
execute if entity @a[tag=mb_live,scores={mb_death=1..}] run return 0
scoreboard players set #mb_ok mb 1
execute as @a[tag=mb_live] unless dimension minecraft:overworld run scoreboard players set #mb_ok mb 0
execute as @a[tag=mb_live] unless entity @s[gamemode=survival,team=mb_game,nbt=!{Health:0.0f}] run scoreboard players set #mb_ok mb 0
execute if score #mb_ok mb matches 0 run return 0
execute if score #mb_mode mb matches 6..7 run return run function minecraft_but:core/round/finish
execute if score #mb_mode mb matches 3 run return run function minecraft_but:core/round/finish
execute if score #mb_mode mb matches 5 run return run function minecraft_but:modes/hot_potato/explode
execute if score #mb_mode mb matches 2..4 if score #mb_groups mb matches 1 run return run function minecraft_but:modes/inventory_swap/groups/begin
tag @a[tag=mb_live] add mb_batch
scoreboard players operation #mb_batch_size mb = #mb_count mb
function minecraft_but:core/round/transfer
