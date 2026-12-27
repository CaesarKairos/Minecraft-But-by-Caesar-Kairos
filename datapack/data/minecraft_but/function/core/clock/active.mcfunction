scoreboard players set #mb_state mb 3
execute if score #mb_pvp mb matches 1 run team modify mb_game friendlyFire true
execute if score #mb_mode mb matches 3 run function minecraft_but:modes/random_laws/draw
execute if score #mb_mode mb matches 5 run function minecraft_but:modes/hot_potato/draw
function minecraft_but:core/clock/interval
