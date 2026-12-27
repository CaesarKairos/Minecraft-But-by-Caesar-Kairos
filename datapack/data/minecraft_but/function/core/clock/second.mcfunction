scoreboard players operation #mb_left mb = #mb_ticks mb
scoreboard players operation #mb_left mb /= #mb_tps mb
execute if score #mb_state mb matches 2 if score #mb_left mb matches 0 run return run function minecraft_but:core/clock/active
execute if score #mb_left mb matches 0 run return run function minecraft_but:core/round/start
execute if score #mb_state mb matches 3 run execute if score #mb_left mb = #mb_warning mb run function minecraft_but:core/clock/warn
execute if score #mb_state mb matches 3 run execute if score #mb_left mb matches 1..3 run title @a[tag=mb_member] title {"score":{"name":"#mb_left","objective":"mb"}}
execute if score #mb_border mb matches 1 run execute as @a[tag=mb_live] run function minecraft_but:core/border
function minecraft_but:core/clock/ui
