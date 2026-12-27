execute unless score #mb_state mb matches 4 run return run tellraw @s "Ação indisponível nesta fase."
scoreboard players operation #mb_state mb = #mb_previous mb
function minecraft_but:core/clock/ui
