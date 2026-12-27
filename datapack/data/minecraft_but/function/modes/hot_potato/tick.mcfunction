execute store result score #mb_carriers mb if entity @a[tag=mb_live,tag=mb_curse]
execute if score #mb_carriers mb matches 0 run return run function minecraft_but:core/round/finish
execute if score #mb_carriers mb = #mb_count mb run function minecraft_but:modes/hot_potato/disarm
scoreboard players remove @a[tag=mb_live,scores={mb_cd=1..}] mb_cd 1
scoreboard players add #mb_scan mb 1
execute if score #mb_scan mb matches 2.. run function minecraft_but:modes/hot_potato/scan
function minecraft_but:core/clock/tick
