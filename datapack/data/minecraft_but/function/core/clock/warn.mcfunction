tellraw @a[tag=mb_member] "Prepare-se para a troca!"
execute if score #mb_mode mb matches 2 run tellraw @a[tag=mb_member] "Feche baús, fornalhas, crafting e inventário. Esvazie o cursor!"
execute if score #mb_sound mb matches 1 run execute as @a[tag=mb_member] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5
