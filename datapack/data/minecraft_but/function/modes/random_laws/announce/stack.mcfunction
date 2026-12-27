data modify storage minecraft_but:meta rule set value "Segure só um por vez"
title @a[tag=mb_member] title "Segure só um por vez"
tellraw @a[tag=mb_member] ["Nova lei • Segure só um por vez | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
