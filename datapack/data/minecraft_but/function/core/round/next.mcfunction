tag @s remove mb_pool
scoreboard players operation @s mb_last = #mb_first mb
execute if entity @a[tag=mb_pool] run function minecraft_but:core/round/link
