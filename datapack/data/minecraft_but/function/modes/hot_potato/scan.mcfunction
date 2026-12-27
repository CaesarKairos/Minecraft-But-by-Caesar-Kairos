scoreboard players set #mb_scan mb 0
scoreboard players set #mb_changed mb 0
execute as @a[tag=mb_live,tag=mb_curse,scores={mb_cd=0}] at @s run function minecraft_but:modes/hot_potato/near with storage minecraft_but:args
execute if score #mb_changed mb matches 1 run function minecraft_but:modes/hot_potato/ui
function minecraft_but:modes/hot_potato/signal
