execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
execute unless dimension minecraft:overworld run return run tellraw @s "Escolha o centro no Overworld."
execute store result score #mb_x mb run data get entity @s Pos[0]
execute store result score #mb_z mb run data get entity @s Pos[2]
function minecraft_but:config/center
