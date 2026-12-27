execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
execute if score #mb_allow_center_slot mb matches 1 if score #mb_enabled mb matches 1 run return run tellraw @s "Mantenha pelo menos uma lei ativa."
execute if score #mb_allow_center_slot mb matches 1 run scoreboard players remove #mb_enabled mb 1
execute if score #mb_allow_center_slot mb matches 0 run scoreboard players add #mb_enabled mb 1
scoreboard players add #mb_allow_center_slot mb 1
execute if score #mb_allow_center_slot mb matches 2 run scoreboard players set #mb_allow_center_slot mb 0
tellraw @s ["Só os três slots centrais • ", {"score": {"name": "#mb_allow_center_slot", "objective": "mb"}}]
