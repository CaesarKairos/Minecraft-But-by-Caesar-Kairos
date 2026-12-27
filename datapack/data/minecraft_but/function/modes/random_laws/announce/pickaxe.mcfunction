data modify storage minecraft_but:meta rule set value "Não segure picaretas"
title @a[tag=mb_member] title "Não segure picaretas"
tellraw @a[tag=mb_member] ["Nova lei • Não segure picaretas | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
