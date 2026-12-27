execute if entity @e[type=item_display,tag=mb_buffer] run return run scoreboard players set #mb_ok mb 0
execute at @a[tag=mb_live,tag=mb_batch,limit=1] run summon minecraft:item_display ~ ~ ~ {Tags:["mb_buffer"],view_range:0f}
execute unless entity @e[type=item_display,tag=mb_buffer,limit=1] run scoreboard players set #mb_ok mb 0
