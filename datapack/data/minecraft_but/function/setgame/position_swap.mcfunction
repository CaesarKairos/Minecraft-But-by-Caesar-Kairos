execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
scoreboard players set #mb_mode mb 1
data modify storage minecraft_but:meta mode set value "Position Swap"
tellraw @s "Position Swap selecionado."
