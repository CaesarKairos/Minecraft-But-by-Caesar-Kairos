data modify storage minecraft_but:meta rule set value "Não cause dano"
title @a[tag=mb_member] title "Não cause dano"
tellraw @a[tag=mb_member] ["Nova lei • Não cause dano | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
