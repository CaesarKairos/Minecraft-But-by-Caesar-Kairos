data modify storage minecraft_but:meta rule set value "Não troque de slot"
title @a[tag=mb_member] title "Não troque de slot"
tellraw @a[tag=mb_member] ["Nova lei • Não troque de slot | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
