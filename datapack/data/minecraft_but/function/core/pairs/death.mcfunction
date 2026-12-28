execute unless score @s mb_session = #mb_session mb run return 0
execute unless entity @s[tag=mb_live] run return 0
execute store result storage minecraft_but:args partner int 1 run scoreboard players get @s mb_partner
function minecraft_but:core/lose
execute if score #mb_mode mb matches 6 run tellraw @a[tag=mb_member] ["Dupla ", {"score": {"name": "@s", "objective": "mb_group"}}, " eliminada."]
execute if score #mb_mode mb matches 6 run function minecraft_but:core/pairs/linked with storage minecraft_but:args
