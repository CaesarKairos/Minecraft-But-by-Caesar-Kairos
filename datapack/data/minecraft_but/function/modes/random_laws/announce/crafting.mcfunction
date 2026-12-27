data modify storage minecraft_but:meta rule set value "Não use bancadas"
title @a[tag=mb_member] title "Não use bancadas"
tellraw @a[tag=mb_member] ["Nova lei • Não use bancadas | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
