data modify storage minecraft_but:meta rule set value "Não coloque blocos"
title @a[tag=mb_member] title "Não coloque blocos"
tellraw @a[tag=mb_member] ["Nova lei • Não coloque blocos | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
