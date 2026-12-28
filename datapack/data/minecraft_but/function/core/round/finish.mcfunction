scoreboard players set #mb_state mb 3
scoreboard players add #mb_round mb 1
execute if score #mb_border mb matches 1 run scoreboard players operation #mb_size mb -= #mb_step mb
execute if score #mb_size mb < #mb_minimum mb run scoreboard players operation #mb_size mb = #mb_minimum mb
scoreboard players operation #mb_half mb = #mb_size mb
scoreboard players operation #mb_half mb /= #mb_two mb
execute if score #mb_mode mb matches 6..7 run tellraw @a[tag=mb_member] ["Rodada ", {"score": {"name": "#mb_round", "objective": "mb"}}, " concluída."]
execute if score #mb_mode mb matches 1..2 run tellraw @a[tag=mb_member] "Troca concluída."
execute if score #mb_mode mb matches 3 run function minecraft_but:modes/random_laws/draw
execute if score #mb_mode mb matches 5 run function minecraft_but:modes/hot_potato/draw
function minecraft_but:core/clock/interval
