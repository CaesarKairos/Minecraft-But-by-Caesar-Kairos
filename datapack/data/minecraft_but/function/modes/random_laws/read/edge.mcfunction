function minecraft_but:core/distance
scoreboard players operation #mb_edge mb = #mb_half mb
scoreboard players remove #mb_edge mb 8
execute if score @s mb_x > #mb_edge mb run function minecraft_but:modes/random_laws/violation/edge
