tag @s remove mb_anchor
tag @s remove mb_mover
execute if score #mb_ok mb matches 0 run scoreboard players reset @s mb_partner
execute if score #mb_ok mb matches 0 run scoreboard players reset @s mb_group
execute if score #mb_ok mb matches 0 run scoreboard players reset @s mb_id
