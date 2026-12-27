data modify storage minecraft_but:meta rule set value "Não pise em madeira"
title @a[tag=mb_member] title "Não pise em madeira"
tellraw @a[tag=mb_member] ["Nova lei • Não pise em madeira | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
