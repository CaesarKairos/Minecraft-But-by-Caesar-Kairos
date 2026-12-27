data modify storage minecraft_but:meta rule set value "Não pule"
title @a[tag=mb_member] title "Não pule"
tellraw @a[tag=mb_member] ["Nova lei • Não pule | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
