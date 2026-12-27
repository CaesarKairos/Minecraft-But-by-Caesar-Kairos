data modify storage minecraft_but:meta rule set value "Sem armadura"
title @a[tag=mb_member] title "Sem armadura"
tellraw @a[tag=mb_member] ["Nova lei • Sem armadura | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
