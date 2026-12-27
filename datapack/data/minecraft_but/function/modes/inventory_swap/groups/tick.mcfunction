scoreboard players add #mb_elapsed mb 1
scoreboard players remove #mb_group_wait mb 1
execute store result bossbar minecraft_but:clock value run scoreboard players get #mb_group_wait mb
execute if score #mb_group_wait mb matches 0 run return run function minecraft_but:modes/inventory_swap/groups/next
