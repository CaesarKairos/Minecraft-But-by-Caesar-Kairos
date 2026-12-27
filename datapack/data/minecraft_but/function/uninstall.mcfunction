execute unless score #mb_state mb matches 0 run return run tellraw @s "Ação indisponível nesta fase."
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
data remove storage minecraft_but:meta ready
data remove storage minecraft_but:meta mode
data remove storage minecraft_but:meta exclusions
data remove storage minecraft_but:meta surprise
tellraw @s "Remova o ZIP antes do próximo /reload."
