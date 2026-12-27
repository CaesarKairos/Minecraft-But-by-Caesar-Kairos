tag @s remove mb_curse
tag @a[tag=mb_receiver,limit=1] add mb_curse
scoreboard players operation @s mb_cd = #mb_cooldown mb
scoreboard players operation @s mb_cd *= #mb_tps mb
scoreboard players operation @a[tag=mb_receiver] mb_cd = @s mb_cd
title @s title {"text":"VOCÊ PASSOU!","color":"green"}
title @a[tag=mb_receiver] title {"text":"AMALDIÇOADO!","color":"red"}
execute if score #mb_sound mb matches 1 run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.6
execute if score #mb_sound mb matches 1 run execute as @a[tag=mb_receiver] at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6
tag @a[tag=mb_receiver] remove mb_receiver
scoreboard players set #mb_changed mb 1
