data modify storage minecraft_but:meta rule set value "Não olhe para baixo"
title @a[tag=mb_member] title "Não olhe para baixo"
tellraw @a[tag=mb_member] ["Nova lei • Não olhe para baixo | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
