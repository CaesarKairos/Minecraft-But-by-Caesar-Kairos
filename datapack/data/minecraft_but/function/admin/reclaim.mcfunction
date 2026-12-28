execute unless score #mb_state mb matches 0 run return run tellraw @s "Ação indisponível nesta fase."
execute unless entity @s[gamemode=survival] run return 0
execute if data storage minecraft_but:vault blocked run return 0
$execute unless data storage minecraft_but:vault stock.s$(session).g$(group).owner run return 0
$data modify storage minecraft_but:vault owner set from storage minecraft_but:vault stock.s$(session).g$(group).owner
execute store success score #mb_changed mb run data modify storage minecraft_but:vault owner set from entity @s UUID
data remove storage minecraft_but:vault owner
execute if score #mb_changed mb matches 1 run return run tellraw @s "Somente quem depositou pode recuperar a pilha."
$data modify storage minecraft_but:args session set value $(session)
$data modify storage minecraft_but:args group set value $(group)
execute at @s run function minecraft_but:modes/shared_vault/take_stack with storage minecraft_but:args
