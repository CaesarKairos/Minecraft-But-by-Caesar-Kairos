data modify storage minecraft_but:meta rule set value "Não pise em pedra"
title @a[tag=mb_member] title "Não pise em pedra"
tellraw @a[tag=mb_member] ["Nova lei • Não pise em pedra | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
