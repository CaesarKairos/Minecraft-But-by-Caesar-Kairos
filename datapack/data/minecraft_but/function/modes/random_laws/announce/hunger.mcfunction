data modify storage minecraft_but:meta rule set value "Mantenha a fome acima de 6"
title @a[tag=mb_member] title "Mantenha a fome acima de 6"
tellraw @a[tag=mb_member] ["Nova lei • Mantenha a fome acima de 6 | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
