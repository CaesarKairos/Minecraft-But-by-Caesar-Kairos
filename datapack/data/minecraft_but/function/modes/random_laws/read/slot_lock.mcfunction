execute store result score @s mb_measure run data get entity @s SelectedItemSlot
execute unless score @s mb_measure = @s mb_slot run function minecraft_but:modes/random_laws/violation/slot_lock
