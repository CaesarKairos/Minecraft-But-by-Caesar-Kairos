scoreboard players operation #mb_ticks mb = #mb_left mb
scoreboard players operation #mb_ticks mb *= #mb_tps mb
execute if score #mb_hidden mb matches 1 run bossbar set minecraft_but:clock max 100
execute if score #mb_hidden mb matches 1 run bossbar set minecraft_but:clock value 100
execute if score #mb_hidden mb matches 0 run execute store result bossbar minecraft_but:clock max run scoreboard players get #mb_ticks mb
execute if score #mb_hidden mb matches 0 run execute store result bossbar minecraft_but:clock value run scoreboard players get #mb_ticks mb
function minecraft_but:core/clock/ui
