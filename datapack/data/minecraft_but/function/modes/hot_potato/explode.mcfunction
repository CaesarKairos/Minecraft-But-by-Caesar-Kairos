tellraw @a[tag=mb_live,tag=mb_curse] "Maldição explodiu!"
execute as @a[tag=mb_live,tag=mb_curse] at @s run particle minecraft:explosion ~ ~1 ~ 0 0 0 0 1 normal @a[tag=mb_member,distance=..32]
execute as @a[tag=mb_live,tag=mb_curse] run function minecraft_but:modes/hot_potato/eliminate
execute store result score #mb_count mb if entity @a[tag=mb_live]
execute if score #mb_count mb matches ..1 run return run function minecraft_but:core/result
gamemode spectator @a[tag=mb_lost,gamemode=survival,nbt=!{Health:0.0f}]
function minecraft_but:core/round/finish
