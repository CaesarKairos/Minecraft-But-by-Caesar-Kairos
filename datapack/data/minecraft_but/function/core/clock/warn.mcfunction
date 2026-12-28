scoreboard players set #mb_hidden mb 0
execute if score #mb_mode mb matches 6..7 if score #mb_border mb matches 1 run tellraw @a[tag=mb_member] ["A borda encolhe em ", {"score": {"name": "#mb_left", "objective": "mb"}}, " s!"]
execute if score #mb_mode mb matches 6..7 if score #mb_border mb matches 0 run tellraw @a[tag=mb_member] ["Próxima rodada em ", {"score": {"name": "#mb_left", "objective": "mb"}}, " s!"]
execute if score #mb_mode mb matches 3 run tellraw @a[tag=mb_member] ["Nova lei em ", {"score": {"name": "#mb_left", "objective": "mb"}}, " s!"]
execute if score #mb_mode mb matches 1..2 run tellraw @a[tag=mb_member] ["Troca em ", {"score": {"name": "#mb_left", "objective": "mb"}}, " s!"]
execute if score #mb_mode mb matches 4 run tellraw @a[tag=mb_member] ["Substituição em ", {"score": {"name": "#mb_left", "objective": "mb"}}, " s! Feche as telas. Seus itens serão removidos."]
execute if score #mb_mode mb matches 5 run tellraw @a[tag=mb_member] ["Maldição explode em ", {"score": {"name": "#mb_left", "objective": "mb"}}, " s!"]
execute if score #mb_mode mb matches 2 run tellraw @a[tag=mb_member] "Guarde o item do cursor e feche as telas. Só os 41 slots serão trocados."
execute if score #mb_sound mb matches 1 run execute as @a[tag=mb_member] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5
