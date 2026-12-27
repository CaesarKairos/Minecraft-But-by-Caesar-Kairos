execute store result storage minecraft_but:args id int 1 run scoreboard players get @s mb_id
execute if score #mb_rule mb matches 27 run return run function minecraft_but:modes/random_laws/rotation with storage minecraft_but:args
function minecraft_but:modes/random_laws/motion with storage minecraft_but:args
