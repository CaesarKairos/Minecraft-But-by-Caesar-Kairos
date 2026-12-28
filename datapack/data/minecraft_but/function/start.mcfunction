execute unless score #mb_state mb matches 1 run return run tellraw @s "Ação indisponível nesta fase."
execute unless score #mb_mode mb matches 1..7 run return 0
execute if score #mb_mode mb matches 4 if entity @a[tag=mb_member,tag=!mb_consent] run return run tellraw @s "Aguarde a confirmação dos inscritos."
execute store result score #mb_count mb if entity @a[tag=mb_member]
execute if score #mb_count mb matches ..1 run return run tellraw @s "São necessários dois inscritos online."
execute if score #mb_mode mb matches 6..7 run scoreboard players set #mb_ok mb 0
execute if score #mb_mode mb matches 6..7 run function minecraft_but:core/pairs/validate
execute if score #mb_mode mb matches 6..7 if score #mb_ok mb matches 0 run return 0
execute if score #mb_count mb > #mb_capacity mb run return run tellraw @s "Capacidade excedida."
scoreboard players set #mb_ok mb 1
execute as @a[tag=mb_member] unless entity @s[gamemode=survival,team=,nbt=!{Health:0.0f}] run scoreboard players set #mb_ok mb 0
execute if score #mb_ok mb matches 0 run return run tellraw @s "Todos precisam estar vivos, em Survival e sem equipe."
execute as @a[tag=mb_member] unless dimension minecraft:overworld run scoreboard players set #mb_ok mb 0
execute if score #mb_ok mb matches 0 run return run tellraw @s "Todos precisam estar no Overworld."
execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run scoreboard players set #mb_ok mb 0
execute if score #mb_ok mb matches 0 run return run tellraw @s "Aguarde a atualização das inscrições."
execute if score #mb_center mb matches 0 unless entity @s[type=player] run return run tellraw @s "Defina o centro."
execute if score #mb_center mb matches 0 run function minecraft_but:config/set_center
execute if score #mb_center mb matches 0 run return 0
scoreboard players operation #mb_size mb = #mb_initial mb
scoreboard players operation #mb_half mb = #mb_size mb
scoreboard players operation #mb_half mb /= #mb_two mb
execute if score #mb_spread mb matches 1 run function minecraft_but:core/spread
execute if score #mb_spread mb matches 1 run execute unless score #mb_ok mb matches 1 run return run tellraw @s "Falha ao espalhar. Confira a região."
scoreboard players set #mb_id mb 0
execute if score #mb_mode mb matches 6..7 run function minecraft_but:core/pairs/prepare
execute if score #mb_mode mb matches 6..7 if score #mb_ok mb matches 0 run return 0
execute if score #mb_mode mb matches 7 run tellraw @a[tag=mb_member] ["Cofre da sessão ", {"score": {"name": "#mb_session", "objective": "mb"}}, " • /trigger mb_deposit set 1 e /trigger mb_take set 1."]
scoreboard players set #mb_state mb 2
title @a[tag=mb_member] times 0 15 5
scoreboard players set #mb_round mb 0
scoreboard players set #mb_elapsed mb 0
team modify mb_game friendlyFire false
team join mb_game @a[tag=mb_member]
execute as @a[tag=mb_member] run function minecraft_but:core/activate
scoreboard players operation #mb_previous_count mb = #mb_count mb
scoreboard players reset @a mb_confirm
scoreboard players reset @a mb_join
scoreboard players reset @a mb_leave
bossbar set minecraft_but:clock players @a[tag=mb_member]
scoreboard players set #mb_hidden mb 0
scoreboard players operation #mb_left mb = #mb_prep mb
function minecraft_but:core/clock/init
tellraw @a[tag=mb_member] "Preparação iniciada."
