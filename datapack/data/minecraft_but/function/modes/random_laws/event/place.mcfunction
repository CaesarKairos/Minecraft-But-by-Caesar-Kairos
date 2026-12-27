advancement revoke @s only minecraft_but:place
execute if entity @s[tag=mb_live] if score #mb_state mb matches 3 if score #mb_mode mb matches 3 if score #mb_rule mb matches 22 if score #mb_grace_ticks mb matches 0 run scoreboard players set @s mb_place 1
