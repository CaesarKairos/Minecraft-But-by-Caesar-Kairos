$execute if data storage minecraft_but:vault stock.s$(session).g$(group) run return run tellraw @s "O cofre já tem uma pilha."
execute unless data entity @s SelectedItem.id run return run tellraw @s "Segure a pilha na mão principal."
$execute store success score #mb_written mb run data modify storage minecraft_but:vault stock.s$(session).g$(group).owner set from entity @s UUID
execute if score #mb_written mb matches 0 run return run function minecraft_but:modes/shared_vault/fail
$execute store success score #mb_written mb run data modify storage minecraft_but:vault stock.s$(session).g$(group).item set from entity @s SelectedItem
execute if score #mb_written mb matches 0 run return run function minecraft_but:modes/shared_vault/fail
execute store success score #mb_written mb run item replace entity @s weapon.mainhand with minecraft:air
execute if score #mb_written mb matches 0 run return run function minecraft_but:modes/shared_vault/fail
execute if items entity @s weapon.mainhand * run return run function minecraft_but:modes/shared_vault/fail
scoreboard players add #mb_stock mb 1
$tellraw @a[tag=mb_live,scores={mb_group=$(group)}] ["Dupla $(group) • Pilha depositada. Use /trigger mb_take set 1."]
