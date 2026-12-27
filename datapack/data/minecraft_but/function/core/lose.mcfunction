tag @s remove mb_curse
tag @s remove mb_receiver
scoreboard players reset @s mb_cd
tag @s remove mb_live
tag @s add mb_lost
tellraw @a[tag=mb_member] ["Eliminado: ", {"selector": "@s"}]
