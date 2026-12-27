data modify storage minecraft_but:meta rule set value "Fique sob um bloco"
title @a[tag=mb_member] title "Fique sob um bloco"
tellraw @a[tag=mb_member] ["Nova lei • Fique sob um bloco | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
