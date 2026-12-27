scoreboard players operation #mb_carriers mb = #mb_count mb
scoreboard players operation #mb_carriers mb *= #mb_percent mb
scoreboard players add #mb_carriers mb 99
scoreboard players set #mb_hundred mb 100
scoreboard players operation #mb_carriers mb /= #mb_hundred mb
execute if score #mb_carriers mb >= #mb_count mb run scoreboard players remove #mb_carriers mb 1
scoreboard players set @a[tag=mb_live] mb_cd 0
scoreboard players set #mb_scan mb 0
execute store result storage minecraft_but:args carriers int 1 run scoreboard players get #mb_carriers mb
execute store result storage minecraft_but:args reach int 1 run scoreboard players get #mb_reach mb
function minecraft_but:modes/hot_potato/select with storage minecraft_but:args
tellraw @a[tag=mb_member] ["Hot Potato • Portadores: ", {"score": {"name": "#mb_carriers", "objective": "mb"}}, " | Aproxime-se de alguém para passar a maldição."]
title @a[tag=mb_curse] title {"text":"AMALDIÇOADO","color":"red"}
function minecraft_but:modes/hot_potato/signal
