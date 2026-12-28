execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
execute if score #mb_state mb matches 1 if score #mb_mode mb matches 4 run return run tellraw @s "Encerre as inscrições antes de trocar de modo."
execute if score #mb_state mb matches 1 if score #mb_mode mb matches 7 run return run tellraw @s "Encerre as inscrições antes de trocar de modo."
execute unless score #mb_state mb matches 0 run return run tellraw @s "Ação indisponível nesta fase."
tellraw @s "A cada rodada, todos os itens que você carrega serão removidos e substituídos por itens aleatórios."
function minecraft_but:modes/random_laws/clear
function minecraft_but:modes/hot_potato/clear
scoreboard players set #mb_mode mb 4
data modify storage minecraft_but:meta mode set value "Random Inventory"
tellraw @s "Random Inventory selecionado."
