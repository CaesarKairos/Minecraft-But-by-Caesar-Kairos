data modify storage minecraft_but:meta rule set value "Não segure machados"
title @a[tag=mb_member] title "Não segure machados"
tellraw @a[tag=mb_member] ["Nova lei • Não segure machados | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
