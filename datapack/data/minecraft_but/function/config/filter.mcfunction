execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
scoreboard players add #mb_filter mb 1
execute if score #mb_filter mb matches 2 run scoreboard players set #mb_filter mb 0
function minecraft_but:config/show
