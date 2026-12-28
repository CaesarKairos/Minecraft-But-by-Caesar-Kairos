scoreboard players set #mb_id mb 0
scoreboard players set #mb_duos mb 0
scoreboard players set #mb_waiting mb 0
scoreboard players set #mb_moved_pairs mb 0
scoreboard players set #mb_practice mb 0
execute if score #mb_count mb matches 2 run scoreboard players set #mb_practice mb 1
execute as @a[tag=mb_member,sort=random] run function minecraft_but:core/pairs/assign
execute as @a[tag=mb_member] unless score @s mb_partner matches 1..500 run scoreboard players set #mb_ok mb 0
execute as @a[tag=mb_anchor] at @s run function minecraft_but:core/pairs/safe
execute if score #mb_ok mb matches 1 as @a[tag=mb_mover] run function minecraft_but:core/pairs/move
execute unless score #mb_moved_pairs mb = #mb_duos mb run scoreboard players set #mb_ok mb 0
execute as @a[tag=mb_member] run function minecraft_but:core/pairs/cleanup
data remove storage minecraft_but:args partner
execute if score #mb_ok mb matches 0 run return run tellraw @a[tag=mb_member] "Reunião interrompida. Confira piso, espaço, borda e inscritos. Reposicione os jogadores e use start novamente."
scoreboard players operation #mb_expected mb = #mb_count mb
execute as @a[tag=mb_member] run function minecraft_but:core/pairs/announce
