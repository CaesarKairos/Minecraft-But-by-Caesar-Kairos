scoreboard players operation #mb_left mb = #mb_interval mb
scoreboard players operation #mb_alert mb = #mb_warning mb
scoreboard players set #mb_hidden mb 0
execute if score #mb_mode mb matches 2 if score #mb_surprise mb matches 1 run function minecraft_but:modes/inventory_swap/surprise
function minecraft_but:core/clock/init
