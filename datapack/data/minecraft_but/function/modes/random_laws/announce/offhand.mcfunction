data modify storage minecraft_but:meta rule set value "Mão secundária vazia"
title @a[tag=mb_member] title "Mão secundária vazia"
tellraw @a[tag=mb_member] ["Nova lei • Mão secundária vazia | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
