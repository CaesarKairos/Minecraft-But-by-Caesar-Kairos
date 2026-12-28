execute if score #mb_surprise mb matches 0 run tellraw @s "Inventory Swap: intervalo fixo."
execute if score #mb_surprise mb matches 1 run tellraw @s "Inventory Swap: surpresa. Aviso de 5 s. Intervalo e aviso configurados acima valem para o relógio fixo."
execute if score #mb_surprise mb matches 1 run execute if score #mb_quick mb matches 1 run tellraw @s "Sorteio: 10 a 20 s."
execute if score #mb_surprise mb matches 1 run execute if score #mb_quick mb matches 0 run tellraw @s "Sorteio: 1 a 5 minutos."
