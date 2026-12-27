data modify storage minecraft_but:meta rule set value "Não pegue fogo"
title @a[tag=mb_member] title "Não pegue fogo"
tellraw @a[tag=mb_member] ["Nova lei • Não pegue fogo | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
