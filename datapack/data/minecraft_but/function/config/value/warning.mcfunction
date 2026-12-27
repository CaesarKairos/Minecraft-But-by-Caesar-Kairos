execute unless score #mb_candidate mb matches 4..86399 run return run tellraw @s "Fora da faixa."
execute unless score #mb_candidate mb < #mb_interval mb run return run tellraw @s "Valor incompatível."
scoreboard players operation #mb_warning mb = #mb_candidate mb
scoreboard players operation #mb_size mb = #mb_initial mb
function minecraft_but:config/show
