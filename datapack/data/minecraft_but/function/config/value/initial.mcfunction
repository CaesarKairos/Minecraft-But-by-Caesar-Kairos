execute unless score #mb_candidate mb matches 32..30000 run return run tellraw @s "Fora da faixa."
execute unless score #mb_minimum mb <= #mb_candidate mb run return run tellraw @s "Valor incompatível."
execute unless score #mb_step mb <= #mb_candidate mb run return run tellraw @s "Valor incompatível."
scoreboard players operation #mb_initial mb = #mb_candidate mb
scoreboard players operation #mb_size mb = #mb_initial mb
function minecraft_but:config/show
