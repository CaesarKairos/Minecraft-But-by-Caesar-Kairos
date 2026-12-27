execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run function minecraft_but:core/restore
execute as @a[scores={mb_leave=1},tag=mb_member] run function minecraft_but:core/restore
execute store result score #mb_count mb if entity @a[tag=mb_member]
execute as @a[scores={mb_join=1},tag=!mb_member] run function minecraft_but:core/join
scoreboard players reset @a mb_join
scoreboard players reset @a mb_leave
execute as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb run scoreboard players enable @s mb_join
scoreboard players enable @a[tag=mb_member] mb_leave
