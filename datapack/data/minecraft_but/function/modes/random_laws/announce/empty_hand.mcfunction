data modify storage minecraft_but:meta rule set value "Mão vazia"
title @a[tag=mb_member] title "Mão vazia"
tellraw @a[tag=mb_member] ["Nova lei • Mão vazia | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
