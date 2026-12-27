execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run function minecraft_but:core/restore
execute as @a[tag=mb_live] if score @s mb_quit matches 1.. run function minecraft_but:core/lose
execute as @a[tag=mb_live] if score @s mb_death matches 1.. run function minecraft_but:core/lose
execute as @a[tag=mb_live] unless entity @s[gamemode=survival,team=mb_game,nbt=!{Health:0.0f}] run function minecraft_but:core/lose
execute as @a[tag=mb_live] unless dimension minecraft:overworld run function minecraft_but:core/lose
execute as @a[tag=mb_member,scores={mb_leave=1}] run function minecraft_but:core/restore
execute as @a[tag=!mb_member,scores={mb_watch=1},gamemode=survival,team=] unless score @s mb_excluded = #mb_session mb if dimension minecraft:overworld run function minecraft_but:core/watch
scoreboard players reset @a mb_leave
scoreboard players reset @a mb_watch
scoreboard players enable @a[tag=mb_member] mb_leave
execute as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb run scoreboard players enable @s mb_watch
gamemode spectator @a[tag=mb_lost,gamemode=survival,nbt=!{Health:0.0f}]
execute store result score #mb_count mb if entity @a[tag=mb_live]
execute if score #mb_count mb matches ..1 run return run function minecraft_but:core/result
bossbar set minecraft_but:clock players @a[tag=mb_member]
execute if score #mb_state mb matches 4 run return 0
function minecraft_but:core/clock/tick
