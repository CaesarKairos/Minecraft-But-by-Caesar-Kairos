tag @s remove mb_live
tag @s add mb_lost
tellraw @a[tag=mb_member] ["Eliminado: ", {"selector": "@s"}]
