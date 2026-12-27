execute store result storage minecraft_but:args x int 1 run scoreboard players get #mb_x mb
execute store result storage minecraft_but:args z int 1 run scoreboard players get #mb_z mb
execute store result storage minecraft_but:args half int 1 run scoreboard players get #mb_half mb
execute store result storage minecraft_but:args spacing int 1 run scoreboard players get #mb_spacing mb
execute store success score #mb_ok mb run function minecraft_but:core/spread_at with storage minecraft_but:args
