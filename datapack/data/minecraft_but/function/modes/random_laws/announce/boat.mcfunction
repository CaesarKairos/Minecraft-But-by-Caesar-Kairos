data modify storage minecraft_but:meta rule set value "Não navegue em barcos"
title @a[tag=mb_member] title "Não navegue em barcos"
tellraw @a[tag=mb_member] ["Nova lei • Não navegue em barcos | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
