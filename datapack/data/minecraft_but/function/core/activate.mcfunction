advancement revoke @s only minecraft_but:consume
advancement revoke @s only minecraft_but:place
execute if score #mb_mode mb matches 1..5 run scoreboard players add #mb_id mb 1
execute if score #mb_mode mb matches 1..5 run scoreboard players operation @s mb_id = #mb_id mb
tag @s add mb_live
tag @s add mb_restore
scoreboard players set @s mb_death 0
scoreboard players set @s mb_quit 0
