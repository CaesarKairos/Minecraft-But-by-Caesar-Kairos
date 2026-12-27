data modify storage minecraft_but:meta rule set value "Alterne o slot a cada 5 s"
title @a[tag=mb_member] title "Alterne o slot a cada 5 s"
tellraw @a[tag=mb_member] ["Nova lei • Alterne o slot a cada 5 s | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
