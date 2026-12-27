data modify storage minecraft_but:meta rule set value "Não use fornalhas"
title @a[tag=mb_member] title "Não use fornalhas"
tellraw @a[tag=mb_member] ["Nova lei • Não use fornalhas | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
