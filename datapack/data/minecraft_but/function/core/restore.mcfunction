execute if entity @s[tag=mb_restore,gamemode=spectator] run gamemode survival @s
execute if entity @s[team=mb_game] run team leave @s
tag @s remove mb_member
tag @s remove mb_live
tag @s remove mb_restore
tag @s remove mb_pool
tag @s remove mb_watch
tag @s remove mb_lost
tag @s remove mb_source
scoreboard players reset @s mb_join
scoreboard players reset @s mb_leave
scoreboard players reset @s mb_watch
scoreboard players reset @s mb_death
scoreboard players reset @s mb_quit
scoreboard players reset @s mb_id
scoreboard players reset @s mb_session
scoreboard players reset @s mb_last
scoreboard players reset @s mb_x
scoreboard players reset @s mb_z
scoreboard players reset @s mb_excluded
scoreboard players reset @s mb_jump
scoreboard players reset @s mb_sprint
scoreboard players reset @s mb_crouch
scoreboard players reset @s mb_no_damage
scoreboard players reset @s mb_drop
scoreboard players reset @s mb_climb
scoreboard players reset @s mb_chest
scoreboard players reset @s mb_sleep
scoreboard players reset @s mb_hurt
scoreboard players reset @s mb_fall
scoreboard players reset @s mb_order
scoreboard players reset @s mb_still
scoreboard players reset @s mb_moved
