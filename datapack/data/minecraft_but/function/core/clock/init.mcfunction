scoreboard players operation #mb_ticks mb = #mb_left mb
scoreboard players operation #mb_ticks mb *= #mb_tps mb
execute store result bossbar minecraft_but:clock max run scoreboard players get #mb_ticks mb
function minecraft_but:core/clock/ui
