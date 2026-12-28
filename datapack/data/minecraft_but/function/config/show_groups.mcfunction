execute if score #mb_groups mb matches 1 run tellraw @s ["Inventários • grupos de até ", {"score": {"name": "#mb_group_size", "objective": "mb"}}, " • 1 s entre grupos."]
execute if score #mb_groups mb matches 0 run tellraw @s "Inventários • operação simultânea."
