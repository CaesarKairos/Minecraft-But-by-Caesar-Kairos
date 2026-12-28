function minecraft_but:core/distance
execute if score #mb_border mb matches 1 if score @s mb_x >= #mb_half mb run return run scoreboard players set #mb_ok mb 0
execute unless loaded ~ ~ ~ run return run scoreboard players set #mb_ok mb 0
execute store result score #mb_floor mb run data get entity @s Pos[1] 1000
scoreboard players operation #mb_floor mb %= #mb_thousand mb
execute unless score #mb_floor mb matches 0 run return run scoreboard players set #mb_ok mb 0
execute unless block ~-0.31 ~-1 ~-0.31 #minecraft_but:safe_floor run return run scoreboard players set #mb_ok mb 0
execute unless block ~-0.31 ~ ~-0.31 minecraft:air run return run scoreboard players set #mb_ok mb 0
execute unless block ~-0.31 ~1 ~-0.31 minecraft:air run return run scoreboard players set #mb_ok mb 0
execute unless block ~-0.31 ~-1 ~0.31 #minecraft_but:safe_floor run return run scoreboard players set #mb_ok mb 0
execute unless block ~-0.31 ~ ~0.31 minecraft:air run return run scoreboard players set #mb_ok mb 0
execute unless block ~-0.31 ~1 ~0.31 minecraft:air run return run scoreboard players set #mb_ok mb 0
execute unless block ~0.31 ~-1 ~-0.31 #minecraft_but:safe_floor run return run scoreboard players set #mb_ok mb 0
execute unless block ~0.31 ~ ~-0.31 minecraft:air run return run scoreboard players set #mb_ok mb 0
execute unless block ~0.31 ~1 ~-0.31 minecraft:air run return run scoreboard players set #mb_ok mb 0
execute unless block ~0.31 ~-1 ~0.31 #minecraft_but:safe_floor run return run scoreboard players set #mb_ok mb 0
execute unless block ~0.31 ~ ~0.31 minecraft:air run return run scoreboard players set #mb_ok mb 0
execute unless block ~0.31 ~1 ~0.31 minecraft:air run return run scoreboard players set #mb_ok mb 0
