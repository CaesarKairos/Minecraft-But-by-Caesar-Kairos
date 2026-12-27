scoreboard objectives add mb dummy
scoreboard objectives add mb_join trigger
scoreboard objectives add mb_leave trigger
scoreboard objectives add mb_watch trigger
scoreboard objectives add mb_death deathCount
scoreboard objectives add mb_quit minecraft.custom:minecraft.leave_game
scoreboard objectives add mb_id dummy
scoreboard objectives add mb_session dummy
scoreboard objectives add mb_last dummy
scoreboard objectives add mb_x dummy
scoreboard objectives add mb_z dummy
scoreboard objectives add mb_order dummy
scoreboard objectives add mb_still dummy
scoreboard objectives add mb_moved dummy
team add mb_game
bossbar add minecraft_but:clock "Minecraft, But..."
scoreboard players set #mb_state mb 0
scoreboard players set #mb_mode mb 0
scoreboard players set #mb_count mb 0
scoreboard players set #mb_session mb 0
scoreboard players set #mb_x mb 0
scoreboard players set #mb_z mb 0
scoreboard players set #mb_round mb 0
scoreboard players set #mb_elapsed mb 0
scoreboard players set #mb_tps mb 20
scoreboard players set #mb_two mb 2
scoreboard players set #mb_minute mb 60
scoreboard players set #mb_neg mb -1
scoreboard players set #mb_center mb 0
function minecraft_but:config/preset/default
data modify storage minecraft_but:meta ready set value 1b
