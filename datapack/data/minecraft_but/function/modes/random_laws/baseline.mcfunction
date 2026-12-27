execute if score #mb_rule mb matches 1 run function minecraft_but:modes/random_laws/baseline/jump
execute if score #mb_rule mb matches 2 run function minecraft_but:modes/random_laws/baseline/sprint
execute if score #mb_rule mb matches 3 run function minecraft_but:modes/random_laws/baseline/crouch
execute if score #mb_rule mb matches 6 run function minecraft_but:modes/random_laws/baseline/no_damage
execute if score #mb_rule mb matches 9 run function minecraft_but:modes/random_laws/baseline/drop
execute if score #mb_rule mb matches 11 run function minecraft_but:modes/random_laws/baseline/chest
execute if score #mb_rule mb matches 13 run function minecraft_but:modes/random_laws/baseline/hurt
execute if score #mb_rule mb matches 16 run function minecraft_but:modes/random_laws/baseline/fall
execute if score #mb_rule mb matches 17 run function minecraft_but:modes/random_laws/baseline/crafting
execute if score #mb_rule mb matches 18 run function minecraft_but:modes/random_laws/baseline/furnace
execute if score #mb_rule mb matches 19 run function minecraft_but:modes/random_laws/baseline/swim
execute if score #mb_rule mb matches 20 run function minecraft_but:modes/random_laws/baseline/boat
execute if score #mb_rule mb matches 21 run function minecraft_but:modes/random_laws/baseline/consume
execute if score #mb_rule mb matches 22 run function minecraft_but:modes/random_laws/baseline/place
execute if score #mb_rule mb matches 28 run function minecraft_but:modes/random_laws/baseline/slot_lock
execute if score #mb_rule mb matches 29 run function minecraft_but:modes/random_laws/baseline/slot_move
execute if score #mb_rule mb matches 8 run scoreboard players set @a[tag=mb_live] mb_still 0
execute if score #mb_rule mb matches 8 run data remove storage minecraft_but:laws positions
execute if score #mb_rule mb matches 27 run data remove storage minecraft_but:laws rotations
execute if score #mb_rule mb matches 27 run scoreboard players set @a[tag=mb_live] mb_moved 0
execute if score #mb_rule mb matches 8 run execute as @a[tag=mb_live] run function minecraft_but:modes/random_laws/position
execute if score #mb_rule mb matches 27 run execute as @a[tag=mb_live] run function minecraft_but:modes/random_laws/position
