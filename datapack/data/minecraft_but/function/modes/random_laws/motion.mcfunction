$execute store success score @s mb_moved run data modify storage minecraft_but:laws positions.p$(id) set from entity @s Pos
execute if score @s mb_moved matches 1 run scoreboard players set @s mb_still 0
execute if score @s mb_moved matches 0 run scoreboard players add @s mb_still 1
execute if score @s mb_still matches 100.. run function minecraft_but:modes/random_laws/violation/move
