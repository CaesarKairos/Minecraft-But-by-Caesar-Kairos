execute if score #mb_rule mb matches 1 run function minecraft_but:modes/random_laws/baseline/jump
execute if score #mb_rule mb matches 2 run function minecraft_but:modes/random_laws/baseline/sprint
execute if score #mb_rule mb matches 3 run function minecraft_but:modes/random_laws/baseline/crouch
execute if score #mb_rule mb matches 6 run function minecraft_but:modes/random_laws/baseline/no_damage
execute if score #mb_rule mb matches 9 run function minecraft_but:modes/random_laws/baseline/drop
execute if score #mb_rule mb matches 10 run function minecraft_but:modes/random_laws/baseline/climb
execute if score #mb_rule mb matches 11 run function minecraft_but:modes/random_laws/baseline/chest
execute if score #mb_rule mb matches 12 run function minecraft_but:modes/random_laws/baseline/sleep
execute if score #mb_rule mb matches 13 run function minecraft_but:modes/random_laws/baseline/hurt
execute if score #mb_rule mb matches 16 run function minecraft_but:modes/random_laws/baseline/fall
execute if score #mb_rule mb matches 8 run scoreboard players set @a[tag=mb_live] mb_still 0
execute if score #mb_rule mb matches 8 run data remove storage minecraft_but:laws positions
execute if score #mb_rule mb matches 8 run execute as @a[tag=mb_live] run function minecraft_but:modes/random_laws/position
