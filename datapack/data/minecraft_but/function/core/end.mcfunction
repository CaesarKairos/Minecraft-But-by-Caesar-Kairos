scoreboard players set #mb_state mb 5
bossbar set minecraft_but:clock players
title @a[tag=mb_member] reset
execute as @a[tag=mb_member] run function minecraft_but:core/restore
function minecraft_but:modes/random_laws/clear
function minecraft_but:modes/inventory_swap/groups/reset
team empty mb_game
scoreboard players reset @a mb_join
scoreboard players reset @a mb_watch
scoreboard players reset @a mb_leave
scoreboard players add #mb_session mb 1
scoreboard players set #mb_count mb 0
scoreboard players set #mb_state mb 0
