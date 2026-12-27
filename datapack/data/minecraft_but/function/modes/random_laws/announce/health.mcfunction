data modify storage minecraft_but:meta rule set value "Mantenha mais de 3 corações"
title @a[tag=mb_member] title "Mantenha mais de 3 corações"
tellraw @a[tag=mb_member] ["Nova lei • Mantenha mais de 3 corações | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
