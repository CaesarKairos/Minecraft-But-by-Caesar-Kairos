data modify storage minecraft_but:meta rule set value "Não durma"
title @a[tag=mb_member] title "Não durma"
tellraw @a[tag=mb_member] ["Nova lei • Não durma | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
