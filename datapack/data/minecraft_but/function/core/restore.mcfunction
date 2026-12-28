execute if entity @s[tag=mb_restore,gamemode=spectator] run gamemode survival @s
execute if entity @s[team=mb_game] run team leave @s
tag @s remove mb_member
tag @s remove mb_live
tag @s remove mb_restore
tag @s remove mb_pool
tag @s remove mb_watch
tag @s remove mb_lost
tag @s remove mb_source
tag @s remove mb_pending
tag @s remove mb_batch
tag @s remove mb_curse
tag @s remove mb_receiver
tag @s remove mb_consent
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
scoreboard players reset @s mb_confirm
scoreboard players reset @s mb_cd
scoreboard players reset @s mb_jump
scoreboard players reset @s mb_sprint
scoreboard players reset @s mb_crouch
scoreboard players reset @s mb_no_damage
scoreboard players reset @s mb_drop
scoreboard players reset @s mb_chest
scoreboard players reset @s mb_hurt
scoreboard players reset @s mb_fall
scoreboard players reset @s mb_crafting
scoreboard players reset @s mb_furnace
scoreboard players reset @s mb_swim
scoreboard players reset @s mb_boat
scoreboard players reset @s mb_consume
scoreboard players reset @s mb_place
scoreboard players reset @s mb_slot
scoreboard players reset @s mb_change
scoreboard players reset @s mb_measure
scoreboard players reset @s mb_order
scoreboard players reset @s mb_still
scoreboard players reset @s mb_moved
scoreboard players reset @s mb_partner
scoreboard players reset @s mb_group
scoreboard players reset @s mb_roster
scoreboard players reset @s mb_take
scoreboard players reset @s mb_deposit
