execute unless score #mb_state mb matches 0 run return run tellraw @s "Ação indisponível nesta fase."
execute if score #mb_stock mb matches 1.. run return 0
execute if data storage minecraft_but:vault blocked run return 0
data remove storage minecraft_but:meta v7
data remove storage minecraft_but:args group
data remove storage minecraft_but:args partner
data remove storage minecraft_but:args session
execute if entity @a[tag=mb_restore] run return run tellraw @s "Aguarde a restauração dos jogadores."
bossbar remove minecraft_but:clock
team remove mb_game
scoreboard objectives remove mb
scoreboard objectives remove mb_join
scoreboard objectives remove mb_leave
scoreboard objectives remove mb_watch
scoreboard objectives remove mb_death
scoreboard objectives remove mb_quit
scoreboard objectives remove mb_id
scoreboard objectives remove mb_session
scoreboard objectives remove mb_last
scoreboard objectives remove mb_x
scoreboard objectives remove mb_z
scoreboard objectives remove mb_excluded
scoreboard objectives remove mb_confirm
scoreboard objectives remove mb_cd
scoreboard objectives remove mb_jump
scoreboard objectives remove mb_sprint
scoreboard objectives remove mb_crouch
scoreboard objectives remove mb_no_damage
scoreboard objectives remove mb_drop
scoreboard objectives remove mb_chest
scoreboard objectives remove mb_hurt
scoreboard objectives remove mb_fall
scoreboard objectives remove mb_crafting
scoreboard objectives remove mb_furnace
scoreboard objectives remove mb_swim
scoreboard objectives remove mb_boat
scoreboard objectives remove mb_consume
scoreboard objectives remove mb_place
scoreboard objectives remove mb_slot
scoreboard objectives remove mb_change
scoreboard objectives remove mb_measure
scoreboard objectives remove mb_order
scoreboard objectives remove mb_still
scoreboard objectives remove mb_moved
scoreboard objectives remove mb_partner
scoreboard objectives remove mb_group
scoreboard objectives remove mb_roster
scoreboard objectives remove mb_take
scoreboard objectives remove mb_deposit
data remove storage minecraft_but:meta v6
data remove storage minecraft_but:meta ready
data remove storage minecraft_but:meta mode
data remove storage minecraft_but:meta exclusions
data remove storage minecraft_but:meta surprise
data remove storage minecraft_but:meta laws
data remove storage minecraft_but:meta catalog50
data remove storage minecraft_but:meta groups
data remove storage minecraft_but:meta rule
data remove storage minecraft_but:args minutes
data remove storage minecraft_but:args seconds
tellraw @s "Remova o ZIP antes do próximo /reload."
