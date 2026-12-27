function minecraft_but:core/distance
execute if score @s mb_x > #mb_half mb run damage @s 1 minecraft:outside_border
