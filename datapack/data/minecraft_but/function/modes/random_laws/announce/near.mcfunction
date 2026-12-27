data modify storage minecraft_but:meta rule set value "Mantenha distância"
title @a[tag=mb_member] title "Mantenha distância"
tellraw @a[tag=mb_member] ["Nova lei • Mantenha distância | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
