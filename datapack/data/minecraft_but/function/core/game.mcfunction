execute if score #mb_mode mb matches 6..7 as @a[tag=mb_live] if score @s mb_quit matches 1.. run function minecraft_but:core/pairs/abandon
execute if score #mb_mode mb matches 6..7 as @a[tag=mb_live] if score @s mb_death matches 1.. run function minecraft_but:core/pairs/death
execute if score #mb_mode mb matches 6..7 as @a[tag=mb_live,nbt={Health:0.0f}] run function minecraft_but:core/pairs/death
execute as @a[tag=mb_live] if score @s mb_quit matches 1.. run function minecraft_but:core/lose
execute as @a[tag=mb_live] if score @s mb_death matches 1.. run function minecraft_but:core/lose
execute as @a[tag=mb_live] unless entity @s[gamemode=survival,team=mb_game] run function minecraft_but:core/lose
execute as @a[tag=mb_live] unless dimension minecraft:overworld run function minecraft_but:core/lose
execute if score #mb_mode mb matches 6..7 as @a[tag=mb_live,scores={mb_leave=1}] run function minecraft_but:core/pairs/abandon
execute if entity @a[tag=mb_member,scores={mb_leave=1}] run scoreboard players set #mb_previous_count mb -1
execute as @a[tag=mb_member,scores={mb_leave=1}] run function minecraft_but:core/restore
execute as @a[tag=!mb_member,scores={mb_watch=1},gamemode=survival,team=] unless score @s mb_excluded = #mb_session mb if dimension minecraft:overworld run function minecraft_but:core/watch
scoreboard players reset @a[scores={mb_leave=1..}] mb_leave
scoreboard players reset @a[scores={mb_leave=..-1}] mb_leave
scoreboard players reset @a[scores={mb_watch=1..}] mb_watch
scoreboard players reset @a[scores={mb_watch=..-1}] mb_watch
scoreboard players enable @a[tag=mb_member] mb_leave
execute as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb unless score @s mb_watch matches 0 run scoreboard players enable @s mb_watch
execute if score #mb_state mb matches 3 if score #mb_mode mb matches 3 if score #mb_grace_ticks mb matches 0 run function minecraft_but:modes/random_laws/check
execute store result score #mb_count mb if entity @a[tag=mb_live]
execute if score #mb_mode mb matches 6..7 run function minecraft_but:core/pairs/result
execute if score #mb_state mb matches 0 run return 0
gamemode spectator @a[tag=mb_lost,gamemode=survival,nbt=!{Health:0.0f}]
execute if score #mb_mode mb matches 1..5 if score #mb_count mb matches ..1 run return run function minecraft_but:core/result
execute if score #mb_mode mb matches 7 run function minecraft_but:modes/shared_vault/tick
execute if score #mb_state mb matches 6 run return 0
execute unless score #mb_count mb = #mb_previous_count mb run bossbar set minecraft_but:clock players @a[tag=mb_member]
scoreboard players operation #mb_previous_count mb = #mb_count mb
execute if score #mb_state mb matches 4 run return 0
execute if score #mb_mode mb matches 5 if score #mb_state mb matches 3 run return run function minecraft_but:modes/hot_potato/tick
execute if score #mb_batching mb matches 1 run return run function minecraft_but:modes/inventory_swap/groups/tick
function minecraft_but:core/clock/tick
