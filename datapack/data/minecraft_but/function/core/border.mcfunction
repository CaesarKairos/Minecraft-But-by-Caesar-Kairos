execute store result score @s mb_x run data get entity @s Pos[0]
scoreboard players operation @s mb_x -= #mb_x mb
execute if score @s mb_x matches ..-1 run scoreboard players operation @s mb_x *= #mb_neg mb
execute store result score @s mb_z run data get entity @s Pos[2]
scoreboard players operation @s mb_z -= #mb_z mb
execute if score @s mb_z matches ..-1 run scoreboard players operation @s mb_z *= #mb_neg mb
execute if score @s mb_z > @s mb_x run scoreboard players operation @s mb_x = @s mb_z
execute if score @s mb_x > #mb_half mb run damage @s 1 minecraft:outside_border
