execute store result score @s mb_measure run data get entity @s SelectedItemSlot
execute unless score @s mb_measure matches 3..5 run function minecraft_but:modes/random_laws/violation/center_slot
