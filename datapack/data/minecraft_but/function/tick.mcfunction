execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run function minecraft_but:core/restore
execute if score #mb_state mb matches 0 as @a[tag=mb_member] run function minecraft_but:core/restore
execute if score #mb_state mb matches 1 run function minecraft_but:core/lobby
execute if score #mb_state mb matches 2..4 run function minecraft_but:core/game
