execute unless score #mb_state mb matches 3 run return run tellraw @s "Ação indisponível nesta fase."
execute if score #mb_batching mb matches 1 run return run tellraw @s "Aguarde o fim dos grupos."
execute if score #mb_mode mb matches 3 if score #mb_grace_ticks mb matches 0 run function minecraft_but:modes/random_laws/check
function minecraft_but:core/round/start
