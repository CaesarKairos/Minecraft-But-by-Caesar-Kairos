execute store result score @s mb_measure run data get entity @s foodLevel
execute if score @s mb_measure matches ..6 run function minecraft_but:modes/random_laws/violation/hunger
