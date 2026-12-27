execute store result score #mb_count mb if entity @a[tag=mb_live]
execute if score #mb_count mb matches ..1 run return run function minecraft_but:core/result
execute if entity @a[tag=mb_live,scores={mb_quit=1..}] run return 0
execute if entity @a[tag=mb_live,scores={mb_death=1..}] run return 0
scoreboard players set #mb_ok mb 1
execute as @a[tag=mb_live] unless dimension minecraft:overworld run scoreboard players set #mb_ok mb 0
execute as @a[tag=mb_live] unless entity @s[gamemode=survival,team=mb_game,nbt=!{Health:0.0f}] run scoreboard players set #mb_ok mb 0
execute if score #mb_ok mb matches 0 run return 0
data modify storage minecraft_but:round record set value {}
execute store result storage minecraft_but:round record.session int 1 run scoreboard players get #mb_session mb
execute store result storage minecraft_but:round record.number int 1 run scoreboard players get #mb_round mb
tag @a[tag=mb_live] add mb_pool
execute as @r[tag=mb_pool] run function minecraft_but:core/round/head
scoreboard players set #mb_state mb 6
scoreboard players set #mb_ok mb 1
execute as @a[tag=mb_live] run function minecraft_but:core/round/snapshot
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
execute if score #mb_mode mb matches 2 run function minecraft_but:modes/inventory_swap/prepare
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
data modify storage minecraft_but:round record.writing set value 1b
execute as @a[tag=mb_live] run function minecraft_but:core/round/commit
execute if score #mb_mode mb matches 2 run kill @e[type=item_display,tag=mb_buffer]
execute if score #mb_ok mb matches 0 run return run function minecraft_but:core/round/fail
data remove storage minecraft_but:round record
data remove storage minecraft_but:args id
data remove storage minecraft_but:args donor
scoreboard players set #mb_state mb 3
scoreboard players add #mb_round mb 1
execute if score #mb_border mb matches 1 run scoreboard players operation #mb_size mb -= #mb_step mb
execute if score #mb_size mb < #mb_minimum mb run scoreboard players operation #mb_size mb = #mb_minimum mb
scoreboard players operation #mb_half mb = #mb_size mb
scoreboard players operation #mb_half mb /= #mb_two mb
tellraw @a[tag=mb_member] "Troca concluída."
scoreboard players operation #mb_left mb = #mb_interval mb
function minecraft_but:core/clock/init
