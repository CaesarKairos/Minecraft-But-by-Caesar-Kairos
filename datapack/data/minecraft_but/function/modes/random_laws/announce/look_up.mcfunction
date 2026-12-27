data modify storage minecraft_but:meta rule set value "Não olhe para cima"
title @a[tag=mb_member] title "Não olhe para cima"
tellraw @a[tag=mb_member] ["Nova lei • Não olhe para cima | Tolerância: ", {"score": {"name": "#mb_grace", "objective": "mb"}}, " s"]
