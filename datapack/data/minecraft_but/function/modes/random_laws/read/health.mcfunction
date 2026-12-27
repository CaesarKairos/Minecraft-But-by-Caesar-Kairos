execute store result score @s mb_measure run data get entity @s Health 100
execute if score @s mb_measure matches ..600 run function minecraft_but:modes/random_laws/violation/health
