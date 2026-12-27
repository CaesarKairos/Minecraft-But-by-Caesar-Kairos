data modify storage minecraft_but:meta rule set value "Não saia do chão"
title @a[tag=mb_member] title "Não saia do chão"
tellraw @a[tag=mb_member] ["Nova lei • Não saia do chão | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
