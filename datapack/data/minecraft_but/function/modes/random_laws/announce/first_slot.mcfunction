data modify storage minecraft_but:meta rule set value "Não selecione o primeiro slot"
title @a[tag=mb_member] title "Não selecione o primeiro slot"
tellraw @a[tag=mb_member] ["Nova lei • Não selecione o primeiro slot | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
