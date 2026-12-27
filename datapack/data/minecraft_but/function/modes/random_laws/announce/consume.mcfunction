data modify storage minecraft_but:meta rule set value "Não coma nem beba"
title @a[tag=mb_member] title "Não coma nem beba"
tellraw @a[tag=mb_member] ["Nova lei • Não coma nem beba | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
