execute store result score #mb_pending mb if entity @a[tag=mb_live,tag=mb_pending]
execute if score #mb_pending mb matches 0 run return run function minecraft_but:modes/inventory_swap/groups/finish
execute if score #mb_mode mb matches 2 if score #mb_pending mb matches 1 run return run function minecraft_but:modes/inventory_swap/groups/alone
scoreboard players operation #mb_take mb = #mb_group_size mb
scoreboard players operation #mb_take mb < #mb_pending mb
scoreboard players operation #mb_remaining mb = #mb_pending mb
scoreboard players operation #mb_remaining mb -= #mb_take mb
execute if score #mb_mode mb matches 2 if score #mb_remaining mb matches 1 run scoreboard players remove #mb_take mb 1
execute store result storage minecraft_but:args take int 1 run scoreboard players get #mb_take mb
function minecraft_but:modes/inventory_swap/groups/select with storage minecraft_but:args
execute store result score #mb_batch_size mb if entity @a[tag=mb_batch,tag=mb_live]
execute unless score #mb_batch_size mb = #mb_take mb run return run function minecraft_but:core/round/fail
scoreboard players add #mb_group_number mb 1
function minecraft_but:core/round/transfer
