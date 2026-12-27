execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
function minecraft_but:modes/random_laws/clear
scoreboard players set #mb_mode mb 2
data modify storage minecraft_but:meta mode set value "Inventory Swap"
tellraw @s "Inventory Swap selecionado."
