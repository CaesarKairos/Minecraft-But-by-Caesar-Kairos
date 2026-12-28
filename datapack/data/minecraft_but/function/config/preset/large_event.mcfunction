execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
scoreboard players set #mb_training mb 0
scoreboard players set #mb_prep mb 300
scoreboard players set #mb_interval mb 60
scoreboard players set #mb_warning mb 10
scoreboard players set #mb_border mb 1
scoreboard players set #mb_initial mb 6000
scoreboard players set #mb_step mb 100
scoreboard players set #mb_minimum mb 256
scoreboard players set #mb_pvp mb 1
scoreboard players set #mb_spread mb 1
scoreboard players set #mb_sound mb 1
scoreboard players set #mb_capacity mb 500
scoreboard players set #mb_grace mb 5
scoreboard players set #mb_spacing mb 32
scoreboard players set #mb_groups mb 0
scoreboard players set #mb_group_size mb 10
scoreboard players set #mb_stacks mb 9
scoreboard players set #mb_random_count mb 0
scoreboard players set #mb_amount mb 16
scoreboard players set #mb_filter mb 0
scoreboard players set #mb_percent mb 20
scoreboard players set #mb_reach mb 2
scoreboard players set #mb_cooldown mb 3
execute if score #mb_mode mb matches 1 run scoreboard players set #mb_capacity mb 300
execute if score #mb_mode mb matches 2 run scoreboard players set #mb_capacity mb 50
scoreboard players set #mb_quick mb 0
scoreboard players set #mb_surprise mb 1
scoreboard players operation #mb_size mb = #mb_initial mb
function minecraft_but:config/show
