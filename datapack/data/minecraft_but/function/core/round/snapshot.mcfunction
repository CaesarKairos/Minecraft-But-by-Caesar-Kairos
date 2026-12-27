execute store result storage minecraft_but:args id int 1 run scoreboard players get @s mb_id
execute store result storage minecraft_but:args donor int 1 run scoreboard players get @s mb_last
execute unless score @s mb_id matches 1..500 run return run scoreboard players set #mb_ok mb 0
execute if score @s mb_id = @s mb_last run return run scoreboard players set #mb_ok mb 0
function minecraft_but:core/round/save with storage minecraft_but:args
