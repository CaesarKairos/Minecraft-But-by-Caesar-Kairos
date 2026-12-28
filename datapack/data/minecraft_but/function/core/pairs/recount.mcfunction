scoreboard players reset * mb_roster
scoreboard players set #mb_duos mb 0
execute as @a[tag=mb_live] run function minecraft_but:core/pairs/register
execute if score #mb_mode mb matches 6 run execute as @a[tag=mb_live] run function minecraft_but:core/pairs/check
execute store result score #mb_count mb if entity @a[tag=mb_live]
scoreboard players operation #mb_expected mb = #mb_count mb
