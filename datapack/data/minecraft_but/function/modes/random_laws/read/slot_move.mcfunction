execute store result score @s mb_measure run data get entity @s SelectedItemSlot
execute unless score @s mb_measure = @s mb_slot run scoreboard players set @s mb_change 0
execute if score @s mb_measure = @s mb_slot run scoreboard players add @s mb_change 1
scoreboard players operation @s mb_slot = @s mb_measure
execute if score @s mb_change matches 100.. run function minecraft_but:modes/random_laws/violation/slot_move
