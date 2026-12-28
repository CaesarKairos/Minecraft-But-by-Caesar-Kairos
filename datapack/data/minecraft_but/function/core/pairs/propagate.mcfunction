function minecraft_but:core/lose
execute if score @s mb_quit matches 1.. run return 0
execute if score @s mb_leave matches 1.. run return 0
execute if score @s mb_death matches 1.. run return 0
execute unless entity @s[gamemode=survival,team=mb_game,nbt=!{Health:0.0f}] run return 0
tellraw @s "Sua dupla morreu — vocês foram eliminados."
title @s title {"text":"Sua dupla morreu","color":"red"}
kill @s
execute unless score @s mb_death matches 1.. unless entity @s[nbt={Health:0.0f}] run tellraw @a[tag=mb_member] "O jogo bloqueou a morte do parceiro. A dupla foi eliminada."
