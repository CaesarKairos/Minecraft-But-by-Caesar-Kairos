$execute unless data storage minecraft_but:vault stock.s$(session).g$(group).item.id run return run tellraw @s "Cofre vazio."
execute if items entity @s weapon.offhand * run return run tellraw @s "Esvazie a mão secundária."
execute if entity @e[type=item_display,tag=mb_vault_buffer] run return run function minecraft_but:modes/shared_vault/fail
execute unless loaded ~ ~ ~ run return 0
summon minecraft:item_display ~ ~ ~ {Tags:["mb_vault_buffer"],view_range:0f}
$execute store success score #mb_written mb run data modify entity @e[type=item_display,tag=mb_vault_buffer,limit=1] item set from storage minecraft_but:vault stock.s$(session).g$(group).item
execute if score #mb_written mb matches 0 run return run function minecraft_but:modes/shared_vault/fail
execute store success score #mb_written mb run item replace entity @s weapon.offhand from entity @e[type=item_display,tag=mb_vault_buffer,limit=1] contents
kill @e[type=item_display,tag=mb_vault_buffer,limit=1]
execute if score #mb_written mb matches 0 run return run function minecraft_but:modes/shared_vault/fail
execute unless data entity @s equipment.offhand.id run return run function minecraft_but:modes/shared_vault/fail
$data modify storage minecraft_but:vault verify set from storage minecraft_but:vault stock.s$(session).g$(group).item
execute store success score #mb_changed mb run data modify storage minecraft_but:vault verify set from entity @s equipment.offhand
data remove storage minecraft_but:vault verify
execute if score #mb_changed mb matches 1 run return run function minecraft_but:modes/shared_vault/fail
$execute store success score #mb_written mb run data remove storage minecraft_but:vault stock.s$(session).g$(group)
execute if score #mb_written mb matches 0 run return run function minecraft_but:modes/shared_vault/fail
scoreboard players remove #mb_stock mb 1
$tellraw @a[tag=mb_live,scores={mb_group=$(group)}] ["Dupla $(group) • Pilha retirada."]
tellraw @s "Pilha na mão secundária."
