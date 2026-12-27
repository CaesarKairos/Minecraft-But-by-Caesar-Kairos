scoreboard players operation #mb_choices mb = #mb_enabled mb
execute if score #mb_enabled mb matches 2.. if score #mb_rule mb matches 1.. run scoreboard players remove #mb_choices mb 1
execute store result storage minecraft_but:args draw int 1 run scoreboard players get #mb_choices mb
scoreboard players set #mb_draw mb 1
execute if score #mb_choices mb matches 2.. run function minecraft_but:modes/random_laws/random with storage minecraft_but:args
scoreboard players set #mb_selected mb 0
execute if score #mb_allow_jump mb matches 1 unless score #mb_rule mb matches 1 run function minecraft_but:modes/random_laws/candidate/jump
execute if score #mb_allow_sprint mb matches 1 unless score #mb_rule mb matches 2 run function minecraft_but:modes/random_laws/candidate/sprint
execute if score #mb_allow_crouch mb matches 1 unless score #mb_rule mb matches 3 run function minecraft_but:modes/random_laws/candidate/crouch
execute if score #mb_allow_empty_hand mb matches 1 unless score #mb_rule mb matches 4 run function minecraft_but:modes/random_laws/candidate/empty_hand
execute if score #mb_allow_no_armor mb matches 1 unless score #mb_rule mb matches 5 run function minecraft_but:modes/random_laws/candidate/no_armor
execute if score #mb_allow_no_damage mb matches 1 unless score #mb_rule mb matches 6 run function minecraft_but:modes/random_laws/candidate/no_damage
execute if score #mb_allow_dry mb matches 1 unless score #mb_rule mb matches 7 run function minecraft_but:modes/random_laws/candidate/dry
execute if score #mb_allow_move mb matches 1 unless score #mb_rule mb matches 8 run function minecraft_but:modes/random_laws/candidate/move
execute if score #mb_allow_drop mb matches 1 unless score #mb_rule mb matches 9 run function minecraft_but:modes/random_laws/candidate/drop
execute if score #mb_allow_climb mb matches 1 unless score #mb_rule mb matches 10 run function minecraft_but:modes/random_laws/candidate/climb
execute if score #mb_allow_chest mb matches 1 unless score #mb_rule mb matches 11 run function minecraft_but:modes/random_laws/candidate/chest
execute if score #mb_allow_sleep mb matches 1 unless score #mb_rule mb matches 12 run function minecraft_but:modes/random_laws/candidate/sleep
execute if score #mb_allow_hurt mb matches 1 unless score #mb_rule mb matches 13 run function minecraft_but:modes/random_laws/candidate/hurt
execute if score #mb_allow_offhand mb matches 1 unless score #mb_rule mb matches 14 run function minecraft_but:modes/random_laws/candidate/offhand
execute if score #mb_allow_fire mb matches 1 unless score #mb_rule mb matches 15 run function minecraft_but:modes/random_laws/candidate/fire
execute if score #mb_allow_fall mb matches 1 unless score #mb_rule mb matches 16 run function minecraft_but:modes/random_laws/candidate/fall
execute if score #mb_enabled mb matches 1 if score #mb_rule mb matches 1.. run scoreboard players operation #mb_selected mb = #mb_rule mb
scoreboard players operation #mb_rule mb = #mb_selected mb
scoreboard players operation #mb_grace_ticks mb = #mb_grace mb
scoreboard players operation #mb_grace_ticks mb *= #mb_tps mb
execute if score #mb_rule mb matches 1 run function minecraft_but:modes/random_laws/announce/jump
execute if score #mb_rule mb matches 2 run function minecraft_but:modes/random_laws/announce/sprint
execute if score #mb_rule mb matches 3 run function minecraft_but:modes/random_laws/announce/crouch
execute if score #mb_rule mb matches 4 run function minecraft_but:modes/random_laws/announce/empty_hand
execute if score #mb_rule mb matches 5 run function minecraft_but:modes/random_laws/announce/no_armor
execute if score #mb_rule mb matches 6 run function minecraft_but:modes/random_laws/announce/no_damage
execute if score #mb_rule mb matches 7 run function minecraft_but:modes/random_laws/announce/dry
execute if score #mb_rule mb matches 8 run function minecraft_but:modes/random_laws/announce/move
execute if score #mb_rule mb matches 9 run function minecraft_but:modes/random_laws/announce/drop
execute if score #mb_rule mb matches 10 run function minecraft_but:modes/random_laws/announce/climb
execute if score #mb_rule mb matches 11 run function minecraft_but:modes/random_laws/announce/chest
execute if score #mb_rule mb matches 12 run function minecraft_but:modes/random_laws/announce/sleep
execute if score #mb_rule mb matches 13 run function minecraft_but:modes/random_laws/announce/hurt
execute if score #mb_rule mb matches 14 run function minecraft_but:modes/random_laws/announce/offhand
execute if score #mb_rule mb matches 15 run function minecraft_but:modes/random_laws/announce/fire
execute if score #mb_rule mb matches 16 run function minecraft_but:modes/random_laws/announce/fall
execute if score #mb_sound mb matches 1 run execute as @a[tag=mb_member] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5
