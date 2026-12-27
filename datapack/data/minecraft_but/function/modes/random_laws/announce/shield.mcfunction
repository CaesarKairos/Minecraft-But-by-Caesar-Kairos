data modify storage minecraft_but:meta rule set value "Sem escudo nas mãos"
title @a[tag=mb_member] title "Sem escudo nas mãos"
tellraw @a[tag=mb_member] ["Nova lei • Sem escudo nas mãos | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
