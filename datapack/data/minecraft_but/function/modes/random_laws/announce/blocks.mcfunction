data modify storage minecraft_but:meta rule set value "Não segure blocos de construção"
title @a[tag=mb_member] title "Não segure blocos de construção"
tellraw @a[tag=mb_member] ["Nova lei • Não segure blocos de construção | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
