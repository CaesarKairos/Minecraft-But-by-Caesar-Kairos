data modify storage minecraft_but:meta rule set value "Não segure comida"
title @a[tag=mb_member] title "Não segure comida"
tellraw @a[tag=mb_member] ["Nova lei • Não segure comida | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
