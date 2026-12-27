scoreboard players set #mb_state mb 6
tag @a[tag=mb_source] remove mb_source
kill @e[type=item_display,tag=mb_buffer]
bossbar set minecraft_but:clock name "RECUPERAÇÃO"
tellraw @a[tag=mb_member] "Troca interrompida. Preserve o mundo e consulte minecraft_but:round record."
