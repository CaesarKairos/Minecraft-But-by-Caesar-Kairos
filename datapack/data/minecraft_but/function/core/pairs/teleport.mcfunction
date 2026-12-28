$execute unless score @a[tag=mb_member,scores={mb_id=$(partner)},limit=1] mb_partner = @s mb_id run return run scoreboard players set #mb_ok mb 0
$execute store success score #mb_warp mb run tp @s @a[tag=mb_member,scores={mb_id=$(partner)},limit=1]
execute if score #mb_warp mb matches 0 run return run scoreboard players set #mb_ok mb 0
$execute at @s unless entity @a[tag=mb_member,scores={mb_id=$(partner)},limit=1,distance=..0.01] run return run scoreboard players set #mb_ok mb 0
scoreboard players add #mb_moved_pairs mb 1
