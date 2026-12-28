execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
execute if score #mb_state mb matches 1 if score #mb_mode mb matches 4 run return run tellraw @s "Encerre as inscrições antes de trocar de modo."
execute if score #mb_state mb matches 1 if score #mb_mode mb matches 7 run return run tellraw @s "Encerre as inscrições antes de trocar de modo."
execute unless score #mb_state mb matches 0 run return run tellraw @s "Ação indisponível nesta fase."
tellraw @s "Shared Vault experimental • Guarde seus itens. Deposite uma pilha e retire na mão secundária. Use /trigger mb_confirm set 1."
function minecraft_but:modes/random_laws/clear
function minecraft_but:modes/hot_potato/clear
scoreboard players set #mb_mode mb 7
data modify storage minecraft_but:meta mode set value "Shared Vault"
tellraw @s "Shared Vault selecionado."
