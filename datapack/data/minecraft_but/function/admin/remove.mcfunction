execute unless score #mb_state mb matches 1 run return run tellraw @s "Ação indisponível nesta fase."
execute if entity @s[tag=mb_member] run function minecraft_but:core/restore
execute store result score #mb_count mb if entity @a[tag=mb_member]
