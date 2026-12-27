execute unless score #mb_candidate mb matches 1..128 run return run tellraw @s "Fora da faixa."
scoreboard players operation #mb_spacing mb = #mb_candidate mb
scoreboard players operation #mb_size mb = #mb_initial mb
function minecraft_but:config/show
