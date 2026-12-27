scoreboard players add #mb_elapsed mb 1
scoreboard players remove #mb_ticks mb 1
execute if score #mb_hidden mb matches 0 run execute store result bossbar minecraft_but:clock value run scoreboard players get #mb_ticks mb
execute if score #mb_grace_ticks mb matches 1.. run function minecraft_but:modes/random_laws/tick
scoreboard players operation #mb_remainder mb = #mb_ticks mb
scoreboard players operation #mb_remainder mb %= #mb_tps mb
execute if score #mb_remainder mb matches 0 run function minecraft_but:core/clock/second
