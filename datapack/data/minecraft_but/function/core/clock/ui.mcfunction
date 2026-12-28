title @a[tag=mb_member] actionbar ["Vivos: ", {"score": {"name": "#mb_count", "objective": "mb"}}, " | Rodada: ", {"score": {"name": "#mb_round", "objective": "mb"}}, " | ", {"nbt": "mode", "storage": "minecraft_but:meta"}]
execute if score #mb_mode mb matches 6..7 run execute as @a[tag=mb_live] run function minecraft_but:core/pairs/hud
execute if score #mb_mode mb matches 5 if score #mb_state mb matches 3 run function minecraft_but:modes/hot_potato/ui
execute if score #mb_batching mb matches 1 run return run bossbar set minecraft_but:clock name [{"nbt":"mode","storage":"minecraft_but:meta"}," • GRUPOS"]
execute if score #mb_hidden mb matches 1 run return run bossbar set minecraft_but:clock name "INVENTORY SWAP • TROCA SURPRESA"
execute if score #mb_state mb matches 3 if score #mb_mode mb matches 3 run return run function minecraft_but:modes/random_laws/ui
scoreboard players operation #mb_minutes mb = #mb_left mb
scoreboard players operation #mb_minutes mb /= #mb_minute mb
scoreboard players operation #mb_seconds mb = #mb_left mb
scoreboard players operation #mb_seconds mb %= #mb_minute mb
execute store result storage minecraft_but:args minutes int 1 run scoreboard players get #mb_minutes mb
execute store result storage minecraft_but:args seconds int 1 run scoreboard players get #mb_seconds mb
execute if score #mb_minutes mb matches ..9 run function minecraft_but:core/clock/pad_minutes with storage minecraft_but:args
execute if score #mb_seconds mb matches ..9 run function minecraft_but:core/clock/pad_seconds with storage minecraft_but:args
execute if score #mb_state mb matches 2 run function minecraft_but:core/clock/prep with storage minecraft_but:args
execute if score #mb_state mb matches 3 if score #mb_mode mb matches 5 run return run function minecraft_but:core/clock/potato with storage minecraft_but:args
execute if score #mb_state mb matches 3 if score #mb_mode mb matches 6..7 if score #mb_border mb matches 1 run return run function minecraft_but:core/clock/closing with storage minecraft_but:args
execute if score #mb_state mb matches 3 if score #mb_mode mb matches 6..7 run return run function minecraft_but:core/clock/next with storage minecraft_but:args
execute if score #mb_state mb matches 3 run function minecraft_but:core/clock/run with storage minecraft_but:args
