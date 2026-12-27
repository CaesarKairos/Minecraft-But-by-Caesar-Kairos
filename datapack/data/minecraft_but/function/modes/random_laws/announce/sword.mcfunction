data modify storage minecraft_but:meta rule set value "Não segure espadas"
title @a[tag=mb_member] title "Não segure espadas"
tellraw @a[tag=mb_member] ["Nova lei • Não segure espadas | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
