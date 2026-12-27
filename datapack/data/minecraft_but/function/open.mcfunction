execute unless score #mb_state mb matches 0 run return run tellraw @s "Ação indisponível nesta fase."
execute if score #mb_mode mb matches 0 run return run tellraw @s "Escolha o modo."
scoreboard players add #mb_session mb 1
scoreboard players set #mb_state mb 1
scoreboard players set #mb_count mb 0
tellraw @a "Inscrições abertas. Use /trigger mb_join."
