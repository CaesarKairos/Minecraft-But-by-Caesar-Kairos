data modify storage minecraft_but:meta rule set value "Não sofra dano"
title @a[tag=mb_member] title "Não sofra dano"
tellraw @a[tag=mb_member] ["Nova lei • Não sofra dano | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
