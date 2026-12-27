data modify storage minecraft_but:meta rule set value "Não abra baús"
title @a[tag=mb_member] title "Não abra baús"
tellraw @a[tag=mb_member] ["Nova lei • Não abra baús | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
