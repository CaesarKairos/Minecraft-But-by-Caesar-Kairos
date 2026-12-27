data modify storage minecraft_but:meta rule set value "Não vire a câmera"
title @a[tag=mb_member] title "Não vire a câmera"
tellraw @a[tag=mb_member] ["Nova lei • Não vire a câmera | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
