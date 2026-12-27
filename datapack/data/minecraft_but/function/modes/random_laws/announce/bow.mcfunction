data modify storage minecraft_but:meta rule set value "Não segure arcos"
title @a[tag=mb_member] title "Não segure arcos"
tellraw @a[tag=mb_member] ["Nova lei • Não segure arcos | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
