execute as @a[scores={mb_leave=1},tag=mb_member] run function minecraft_but:core/restore
execute store result score #mb_count mb if entity @a[tag=mb_member]
execute if score #mb_mode mb matches 7 as @a[scores={mb_confirm=1},tag=!mb_member] run function minecraft_but:modes/random_inventory/join
execute if score #mb_mode mb matches 4 as @a[scores={mb_confirm=1},tag=!mb_member] run function minecraft_but:modes/random_inventory/join
scoreboard players reset @a[scores={mb_confirm=1..}] mb_confirm
scoreboard players reset @a[scores={mb_confirm=..-1}] mb_confirm
execute if score #mb_mode mb matches 7 as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb run scoreboard players enable @s mb_confirm
execute if score #mb_mode mb matches 4 as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb run scoreboard players enable @s mb_confirm
execute unless score #mb_mode mb matches 4 unless score #mb_mode mb matches 7 as @a[scores={mb_join=1},tag=!mb_member] run function minecraft_but:core/join
scoreboard players reset @a[scores={mb_join=..-1}] mb_join
scoreboard players reset @a[scores={mb_join=1..}] mb_join
scoreboard players reset @a[scores={mb_leave=..-1}] mb_leave
scoreboard players reset @a[scores={mb_leave=1..}] mb_leave
execute unless score #mb_mode mb matches 4 unless score #mb_mode mb matches 7 as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb unless score @s mb_join matches 0 run scoreboard players enable @s mb_join
scoreboard players enable @a[tag=mb_member] mb_leave
