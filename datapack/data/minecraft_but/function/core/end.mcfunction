scoreboard players set #mb_state mb 5
execute if score #mb_mode mb matches 7 if score #mb_stock mb matches 1.. run tellraw @a[tag=mb_member] ["Pilha pendente. Guarde o número da sessão ", {"score": {"name": "#mb_session", "objective": "mb"}}, " e da dupla para recuperação pelo operador."]
scoreboard players reset * mb_roster
scoreboard players set #mb_duos mb 0
scoreboard players set #mb_expected mb 0
scoreboard players set #mb_practice mb 0
data remove storage minecraft_but:args partner
data remove storage minecraft_but:args group
data remove storage minecraft_but:args session
bossbar set minecraft_but:clock players
title @a[tag=mb_member] reset
title @a[tag=mb_member] actionbar ""
execute as @a[tag=mb_member] run function minecraft_but:core/restore
function minecraft_but:modes/random_laws/clear
function minecraft_but:modes/inventory_swap/groups/reset
function minecraft_but:modes/hot_potato/clear
team empty mb_game
scoreboard players reset @a mb_confirm
scoreboard players reset @a mb_join
scoreboard players reset @a mb_watch
scoreboard players reset @a mb_leave
scoreboard players add #mb_session mb 1
scoreboard players set #mb_count mb 0
scoreboard players set #mb_state mb 0
