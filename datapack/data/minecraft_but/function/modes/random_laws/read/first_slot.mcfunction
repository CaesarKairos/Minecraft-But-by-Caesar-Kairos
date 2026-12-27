execute store result score @s mb_measure run data get entity @s SelectedItemSlot
execute if score @s mb_measure matches 0 run function minecraft_but:modes/random_laws/violation/first_slot
