execute unless score #mb_state mb matches 4 run return run tellraw @s "Ação indisponível nesta fase."
scoreboard players operation #mb_state mb = #mb_previous mb
execute if score #mb_mode mb matches 3 if score #mb_state mb matches 3 run function minecraft_but:modes/random_laws/baseline
function minecraft_but:core/clock/ui
