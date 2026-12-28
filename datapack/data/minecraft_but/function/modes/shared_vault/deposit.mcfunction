execute if score #mb_state mb matches 6 run return 0
execute store result storage minecraft_but:args group int 1 run scoreboard players get @s mb_group
execute store result storage minecraft_but:args session int 1 run scoreboard players get @s mb_session
execute at @s run function minecraft_but:modes/shared_vault/deposit_stack with storage minecraft_but:args
