scoreboard players set #mb_state mb 6
data modify storage minecraft_but:vault blocked set value 1b
data modify storage minecraft_but:vault incident set from storage minecraft_but:args
data modify storage minecraft_but:vault incident.player set from entity @s UUID
bossbar set minecraft_but:clock name "COFRE • RECUPERAÇÃO"
tellraw @a[tag=mb_member] "Cofre interrompido. Preserve o mundo e consulte minecraft_but:vault."
