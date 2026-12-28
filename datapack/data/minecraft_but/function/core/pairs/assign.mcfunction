scoreboard players add #mb_id mb 1
scoreboard players operation @s mb_id = #mb_id mb
execute if score #mb_waiting mb matches 0 run return run function minecraft_but:core/pairs/first
scoreboard players set #mb_waiting mb 0
tag @s add mb_anchor
scoreboard players operation @s mb_group = #mb_duos mb
scoreboard players operation @s mb_partner = #mb_first mb
execute store result storage minecraft_but:args partner int 1 run scoreboard players get @s mb_partner
function minecraft_but:core/pairs/link with storage minecraft_but:args
