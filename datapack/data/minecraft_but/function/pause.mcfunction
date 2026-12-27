execute unless score #mb_state mb matches 2..3 run return run tellraw @s "Ação indisponível nesta fase."
scoreboard players operation #mb_previous mb = #mb_state mb
scoreboard players set #mb_state mb 4
bossbar set minecraft_but:clock name "PAUSA"
