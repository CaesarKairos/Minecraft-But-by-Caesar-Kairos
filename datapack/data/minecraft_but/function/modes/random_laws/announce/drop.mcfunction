data modify storage minecraft_but:meta rule set value "Não solte itens"
title @a[tag=mb_member] title "Não solte itens"
tellraw @a[tag=mb_member] ["Nova lei • Não solte itens | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
