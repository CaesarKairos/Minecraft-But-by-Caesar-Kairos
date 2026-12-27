data modify storage minecraft_but:meta rule set value "Evite a borda"
title @a[tag=mb_member] title "Evite a borda"
tellraw @a[tag=mb_member] ["Nova lei • Evite a borda | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
