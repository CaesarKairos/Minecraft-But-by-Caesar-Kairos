execute if score @s mb_excluded = #mb_session mb run return run tellraw @s "Você está excluído desta partida."
execute unless entity @s[gamemode=survival,team=,nbt=!{Health:0.0f}] run return run tellraw @s "Entre em Survival, vivo e sem equipe."
execute unless dimension minecraft:overworld run return run tellraw @s "Entre no Overworld."
execute if entity @s[tag=mb_member] run return 0
execute if score #mb_count mb >= #mb_capacity mb run return run tellraw @s "Partida cheia."
tag @s add mb_member
scoreboard players operation @s mb_session = #mb_session mb
scoreboard players add #mb_count mb 1
tellraw @s "Inscrição confirmada."
