execute unless score #mb_candidate mb matches 1..16 run return run tellraw @s "Fora da faixa."
scoreboard players operation #mb_amount mb = #mb_candidate mb
scoreboard players operation #mb_size mb = #mb_initial mb
function minecraft_but:config/show
