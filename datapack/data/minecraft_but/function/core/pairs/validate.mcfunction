scoreboard players operation #mb_remainder mb = #mb_count mb
scoreboard players operation #mb_remainder mb %= #mb_two mb
execute if score #mb_remainder mb matches 1 run return run tellraw @s "Número ímpar. Inscreva ou remova uma pessoa para formar duplas."
execute if score #mb_count mb matches 2 unless score #mb_training mb matches 1 run return run tellraw @s "São necessárias duas duplas. Para treinar em dupla, ative config/training."
execute store result score #mb_limit mb run gamerule minecraft:max_command_sequence_length
scoreboard players set #mb_cost mb 65
scoreboard players operation #mb_cost mb *= #mb_count mb
scoreboard players add #mb_cost mb 1200
execute if score #mb_cost mb > #mb_limit mb run return run tellraw @s "Limite de comandos insuficiente para reunir as duplas. Reduza o número de inscritos."
execute if score #mb_mode mb matches 7 if entity @a[tag=mb_member,tag=!mb_consent] run return run tellraw @s "Aguarde a confirmação de todos."
execute if score #mb_mode mb matches 7 if items entity @a[tag=mb_member] container.* * run return run tellraw @s "Guarde os itens do inventário antes de iniciar."
execute if score #mb_mode mb matches 7 if items entity @a[tag=mb_member] armor.* * run return run tellraw @s "Retire a armadura antes de iniciar."
execute if score #mb_mode mb matches 7 if items entity @a[tag=mb_member] weapon.offhand * run return run tellraw @s "Esvazie a mão secundária."
scoreboard players set #mb_ok mb 1
