tag @r[tag=mb_pool] add mb_pick
scoreboard players operation @s mb_last = @a[tag=mb_pick,limit=1] mb_id
execute as @a[tag=mb_pick] run function minecraft_but:core/round/advance
