execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
execute if score #mb_allow_axe mb matches 1 if score #mb_enabled mb matches 1 run return run tellraw @s "Mantenha pelo menos uma lei ativa."
execute if score #mb_allow_axe mb matches 1 run scoreboard players remove #mb_enabled mb 1
execute if score #mb_allow_axe mb matches 0 run scoreboard players add #mb_enabled mb 1
scoreboard players add #mb_allow_axe mb 1
execute if score #mb_allow_axe mb matches 2 run scoreboard players set #mb_allow_axe mb 0
tellraw @s ["Não segure machados • ", {"score": {"name": "#mb_allow_axe", "objective": "mb"}}]
