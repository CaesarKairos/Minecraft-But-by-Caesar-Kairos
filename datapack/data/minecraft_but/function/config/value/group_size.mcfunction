execute unless score #mb_candidate mb matches 3..20 run return run tellraw @s "Fora da faixa."
scoreboard players operation #mb_group_size mb = #mb_candidate mb
scoreboard players operation #mb_size mb = #mb_initial mb
function minecraft_but:config/show
