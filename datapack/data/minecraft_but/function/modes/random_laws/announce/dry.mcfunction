data modify storage minecraft_but:meta rule set value "Não entre na água"
title @a[tag=mb_member] title "Não entre na água"
tellraw @a[tag=mb_member] ["Nova lei • Não entre na água | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
