execute unless score #mb_state mb matches 0 run return run tellraw @s "Ação indisponível nesta fase."
execute unless score #mb_mode mb matches 1..7 run return run tellraw @s "Escolha o modo."
scoreboard players add #mb_session mb 1
scoreboard players set #mb_state mb 1
scoreboard players set #mb_count mb 0
execute if score #mb_mode mb matches 4 run tellraw @a "A cada rodada, todos os itens que você carrega serão removidos e substituídos por itens aleatórios. Para aceitar, use /trigger mb_confirm set 1."
execute if score #mb_mode mb matches 1..3 run tellraw @a "Inscrições abertas. Use /trigger mb_join."
execute if score #mb_mode mb matches 5..6 run tellraw @a "Inscrições abertas. Use /trigger mb_join."
execute if score #mb_mode mb matches 7 run tellraw @a "Shared Vault experimental • Guarde seus itens. Deposite uma pilha e retire na mão secundária. Use /trigger mb_confirm set 1."
