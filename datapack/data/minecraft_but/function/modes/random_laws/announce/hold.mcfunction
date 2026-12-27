data modify storage minecraft_but:meta rule set value "Segure um item"
title @a[tag=mb_member] title "Segure um item"
tellraw @a[tag=mb_member] ["Nova lei • Segure um item | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
