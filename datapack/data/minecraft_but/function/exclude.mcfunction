execute unless score #mb_state mb matches 1..4 run return run tellraw @s "Ação indisponível nesta fase."
execute unless entity @s[type=player] run return run tellraw @s "Use /execute as <jogador> run function minecraft_but:exclude"
execute if score #mb_mode mb matches 6 if entity @s[tag=mb_live] run tellraw @s "A exclusão elimina a dupla inteira."
execute if score #mb_mode mb matches 6..7 if entity @s[tag=mb_live] run function minecraft_but:core/pairs/abandon
execute if entity @s[tag=mb_member] run title @s reset
execute if entity @s[tag=mb_member] run function minecraft_but:core/restore
scoreboard players operation @s mb_excluded = #mb_session mb
scoreboard players reset @s mb_join
scoreboard players reset @s mb_watch
execute if score #mb_state mb matches 1 run execute store result score #mb_count mb if entity @a[tag=mb_member]
execute if score #mb_state mb matches 2..4 run execute store result score #mb_count mb if entity @a[tag=mb_live]
execute if score #mb_state mb matches 2..4 run bossbar set minecraft_but:clock players @a[tag=mb_member]
tellraw @s "Você foi excluído desta partida."
