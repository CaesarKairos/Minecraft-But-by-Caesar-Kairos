execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
scoreboard players reset #mb_cx mb
scoreboard players reset #mb_cz mb
$scoreboard players set #mb_cx mb $(x)
$scoreboard players set #mb_cz mb $(z)
execute unless score #mb_cx mb matches -29980000..29980000 run return run tellraw @s "Centro inválido."
execute unless score #mb_cz mb matches -29980000..29980000 run return run tellraw @s "Centro inválido."
scoreboard players operation #mb_x mb = #mb_cx mb
scoreboard players operation #mb_z mb = #mb_cz mb
function minecraft_but:config/center
