scoreboard players set #mb_state mb 3
execute if score #mb_pvp mb matches 1 run team modify mb_game friendlyFire true
scoreboard players operation #mb_left mb = #mb_interval mb
function minecraft_but:core/clock/init
