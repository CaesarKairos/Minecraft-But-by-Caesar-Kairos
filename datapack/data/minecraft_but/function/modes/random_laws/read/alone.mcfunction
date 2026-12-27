execute store result score @s mb_measure run execute if entity @a[tag=mb_live,distance=..12,limit=2]
execute if score @s mb_measure matches 1 run function minecraft_but:modes/random_laws/violation/alone
