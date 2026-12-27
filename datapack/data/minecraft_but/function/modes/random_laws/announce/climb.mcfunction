data modify storage minecraft_but:meta rule set value "Não escale"
title @a[tag=mb_member] title "Não escale"
tellraw @a[tag=mb_member] ["Nova lei • Não escale | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
