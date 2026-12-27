execute unless score #mb_candidate mb matches 2..500 run return run tellraw @s "Fora da faixa."
scoreboard players operation #mb_capacity mb = #mb_candidate mb
scoreboard players operation #mb_size mb = #mb_initial mb
function minecraft_but:config/show
