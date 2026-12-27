scoreboard players operation #mb_remaining mb = #mb_grace_ticks mb
scoreboard players operation #mb_remaining mb /= #mb_tps mb
execute if score #mb_grace_ticks mb matches 1.. run bossbar set minecraft_but:clock name [{"nbt": "rule", "storage": "minecraft_but:meta"}, " | Toler\u00e2ncia: ", {"score": {"name": "#mb_remaining", "objective": "mb"}}, " s | Nova lei em ", {"score": {"name": "#mb_left", "objective": "mb"}}, " s"]
execute if score #mb_grace_ticks mb matches 0 run bossbar set minecraft_but:clock name [{"nbt": "rule", "storage": "minecraft_but:meta"}, " | Lei ativa | Nova lei em ", {"score": {"name": "#mb_left", "objective": "mb"}}, " s"]
