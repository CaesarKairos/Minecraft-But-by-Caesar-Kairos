tag @s add mb_member
tag @s add mb_restore
tag @s add mb_watch
bossbar set minecraft_but:clock players @a[tag=mb_member]
scoreboard players operation @s mb_session = #mb_session mb
gamemode spectator @s
