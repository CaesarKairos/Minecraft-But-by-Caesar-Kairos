execute store result storage minecraft_but:args id int 1 run scoreboard players get @s mb_id
execute store result storage minecraft_but:args donor int 1 run scoreboard players get @s mb_last
function minecraft_but:core/round/save with storage minecraft_but:args
