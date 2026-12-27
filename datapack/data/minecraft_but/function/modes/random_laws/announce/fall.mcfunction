data modify storage minecraft_but:meta rule set value "Não caia"
title @a[tag=mb_member] title "Não caia"
tellraw @a[tag=mb_member] ["Nova lei • Não caia | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
