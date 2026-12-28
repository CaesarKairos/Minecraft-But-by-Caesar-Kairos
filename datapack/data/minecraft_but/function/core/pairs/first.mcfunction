scoreboard players add #mb_duos mb 1
scoreboard players set #mb_waiting mb 1
scoreboard players operation #mb_first mb = #mb_id mb
tag @s add mb_mover
scoreboard players operation @s mb_group = #mb_duos mb
