$execute if data storage minecraft_but:laws rotations.p$(id) store success score @s mb_moved run data modify storage minecraft_but:laws rotations.p$(id) set from entity @s Rotation
$execute unless data storage minecraft_but:laws rotations.p$(id) run data modify storage minecraft_but:laws rotations.p$(id) set from entity @s Rotation
execute if score @s mb_moved matches 1 run function minecraft_but:modes/random_laws/violation/turn
