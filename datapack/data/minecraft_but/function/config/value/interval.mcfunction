execute unless score #mb_candidate mb matches 5..86400 run return run tellraw @s "Fora da faixa."
execute unless score #mb_warning mb < #mb_candidate mb run return run tellraw @s "Valor incompatível."
execute unless score #mb_grace mb < #mb_candidate mb run return run tellraw @s "Valor incompatível."
execute unless score #mb_cooldown mb < #mb_candidate mb run return run tellraw @s "Valor incompatível."
scoreboard players operation #mb_interval mb = #mb_candidate mb
scoreboard players operation #mb_size mb = #mb_initial mb
function minecraft_but:config/show
