data modify storage minecraft_but:meta rule set value "Não pise na grama"
title @a[tag=mb_member] title "Não pise na grama"
tellraw @a[tag=mb_member] ["Nova lei • Não pise na grama | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
