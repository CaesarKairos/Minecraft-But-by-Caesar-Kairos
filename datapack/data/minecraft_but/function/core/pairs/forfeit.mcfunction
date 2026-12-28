scoreboard players remove #mb_duos mb 1
tellraw @a[tag=mb_member] ["Dupla ", {"score": {"name": "@s", "objective": "mb_group"}}, " eliminada por abandono."]
function minecraft_but:core/lose
