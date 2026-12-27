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
execute if score #mb_allow_ground mb matches 1 unless score #mb_rule mb matches 10 run function minecraft_but:modes/random_laws/candidate/ground
execute if score #mb_allow_chest mb matches 1 unless score #mb_rule mb matches 11 run function minecraft_but:modes/random_laws/candidate/chest
execute if score #mb_allow_hold mb matches 1 unless score #mb_rule mb matches 12 run function minecraft_but:modes/random_laws/candidate/hold
execute if score #mb_allow_hurt mb matches 1 unless score #mb_rule mb matches 13 run function minecraft_but:modes/random_laws/candidate/hurt
execute if score #mb_allow_offhand mb matches 1 unless score #mb_rule mb matches 14 run function minecraft_but:modes/random_laws/candidate/offhand
execute if score #mb_allow_fire mb matches 1 unless score #mb_rule mb matches 15 run function minecraft_but:modes/random_laws/candidate/fire
execute if score #mb_allow_fall mb matches 1 unless score #mb_rule mb matches 16 run function minecraft_but:modes/random_laws/candidate/fall
execute if score #mb_allow_crafting mb matches 1 unless score #mb_rule mb matches 17 run function minecraft_but:modes/random_laws/candidate/crafting
execute if score #mb_allow_furnace mb matches 1 unless score #mb_rule mb matches 18 run function minecraft_but:modes/random_laws/candidate/furnace
execute if score #mb_allow_swim mb matches 1 unless score #mb_rule mb matches 19 run function minecraft_but:modes/random_laws/candidate/swim
execute if score #mb_allow_boat mb matches 1 unless score #mb_rule mb matches 20 run function minecraft_but:modes/random_laws/candidate/boat
execute if score #mb_allow_consume mb matches 1 unless score #mb_rule mb matches 21 run function minecraft_but:modes/random_laws/candidate/consume
execute if score #mb_allow_place mb matches 1 unless score #mb_rule mb matches 22 run function minecraft_but:modes/random_laws/candidate/place
execute if score #mb_allow_near mb matches 1 unless score #mb_rule mb matches 23 run function minecraft_but:modes/random_laws/candidate/near
execute if score #mb_allow_alone mb matches 1 unless score #mb_rule mb matches 24 run function minecraft_but:modes/random_laws/candidate/alone
execute if score #mb_allow_look_down mb matches 1 unless score #mb_rule mb matches 25 run function minecraft_but:modes/random_laws/candidate/look_down
execute if score #mb_allow_look_up mb matches 1 unless score #mb_rule mb matches 26 run function minecraft_but:modes/random_laws/candidate/look_up
execute if score #mb_allow_turn mb matches 1 unless score #mb_rule mb matches 27 run function minecraft_but:modes/random_laws/candidate/turn
execute if score #mb_allow_slot_lock mb matches 1 unless score #mb_rule mb matches 28 run function minecraft_but:modes/random_laws/candidate/slot_lock
execute if score #mb_allow_slot_move mb matches 1 unless score #mb_rule mb matches 29 run function minecraft_but:modes/random_laws/candidate/slot_move
execute if score #mb_allow_first_slot mb matches 1 unless score #mb_rule mb matches 30 run function minecraft_but:modes/random_laws/candidate/first_slot
execute if score #mb_allow_center_slot mb matches 1 unless score #mb_rule mb matches 31 run function minecraft_but:modes/random_laws/candidate/center_slot
execute if score #mb_allow_shield mb matches 1 unless score #mb_rule mb matches 32 run function minecraft_but:modes/random_laws/candidate/shield
execute if score #mb_allow_sword mb matches 1 unless score #mb_rule mb matches 33 run function minecraft_but:modes/random_laws/candidate/sword
execute if score #mb_allow_axe mb matches 1 unless score #mb_rule mb matches 34 run function minecraft_but:modes/random_laws/candidate/axe
execute if score #mb_allow_pickaxe mb matches 1 unless score #mb_rule mb matches 35 run function minecraft_but:modes/random_laws/candidate/pickaxe
execute if score #mb_allow_bow mb matches 1 unless score #mb_rule mb matches 36 run function minecraft_but:modes/random_laws/candidate/bow
execute if score #mb_allow_food mb matches 1 unless score #mb_rule mb matches 37 run function minecraft_but:modes/random_laws/candidate/food
execute if score #mb_allow_blocks mb matches 1 unless score #mb_rule mb matches 38 run function minecraft_but:modes/random_laws/candidate/blocks
execute if score #mb_allow_stack mb matches 1 unless score #mb_rule mb matches 39 run function minecraft_but:modes/random_laws/candidate/stack
execute if score #mb_allow_free_slot mb matches 1 unless score #mb_rule mb matches 40 run function minecraft_but:modes/random_laws/candidate/free_slot
execute if score #mb_allow_health mb matches 1 unless score #mb_rule mb matches 41 run function minecraft_but:modes/random_laws/candidate/health
execute if score #mb_allow_hunger mb matches 1 unless score #mb_rule mb matches 42 run function minecraft_but:modes/random_laws/candidate/hunger
execute if score #mb_allow_height mb matches 1 unless score #mb_rule mb matches 43 run function minecraft_but:modes/random_laws/candidate/height
execute if score #mb_allow_depth mb matches 1 unless score #mb_rule mb matches 44 run function minecraft_but:modes/random_laws/candidate/depth
execute if score #mb_allow_edge mb matches 1 unless score #mb_rule mb matches 45 run function minecraft_but:modes/random_laws/candidate/edge
execute if score #mb_allow_grass mb matches 1 unless score #mb_rule mb matches 46 run function minecraft_but:modes/random_laws/candidate/grass
execute if score #mb_allow_stone mb matches 1 unless score #mb_rule mb matches 47 run function minecraft_but:modes/random_laws/candidate/stone
execute if score #mb_allow_wood mb matches 1 unless score #mb_rule mb matches 48 run function minecraft_but:modes/random_laws/candidate/wood
execute if score #mb_allow_sky mb matches 1 unless score #mb_rule mb matches 49 run function minecraft_but:modes/random_laws/candidate/sky
execute if score #mb_allow_roof mb matches 1 unless score #mb_rule mb matches 50 run function minecraft_but:modes/random_laws/candidate/roof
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
execute if score #mb_rule mb matches 10 run function minecraft_but:modes/random_laws/announce/ground
execute if score #mb_rule mb matches 11 run function minecraft_but:modes/random_laws/announce/chest
execute if score #mb_rule mb matches 12 run function minecraft_but:modes/random_laws/announce/hold
execute if score #mb_rule mb matches 13 run function minecraft_but:modes/random_laws/announce/hurt
execute if score #mb_rule mb matches 14 run function minecraft_but:modes/random_laws/announce/offhand
execute if score #mb_rule mb matches 15 run function minecraft_but:modes/random_laws/announce/fire
execute if score #mb_rule mb matches 16 run function minecraft_but:modes/random_laws/announce/fall
execute if score #mb_rule mb matches 17 run function minecraft_but:modes/random_laws/announce/crafting
execute if score #mb_rule mb matches 18 run function minecraft_but:modes/random_laws/announce/furnace
execute if score #mb_rule mb matches 19 run function minecraft_but:modes/random_laws/announce/swim
execute if score #mb_rule mb matches 20 run function minecraft_but:modes/random_laws/announce/boat
execute if score #mb_rule mb matches 21 run function minecraft_but:modes/random_laws/announce/consume
execute if score #mb_rule mb matches 22 run function minecraft_but:modes/random_laws/announce/place
execute if score #mb_rule mb matches 23 run function minecraft_but:modes/random_laws/announce/near
execute if score #mb_rule mb matches 24 run function minecraft_but:modes/random_laws/announce/alone
execute if score #mb_rule mb matches 25 run function minecraft_but:modes/random_laws/announce/look_down
execute if score #mb_rule mb matches 26 run function minecraft_but:modes/random_laws/announce/look_up
execute if score #mb_rule mb matches 27 run function minecraft_but:modes/random_laws/announce/turn
execute if score #mb_rule mb matches 28 run function minecraft_but:modes/random_laws/announce/slot_lock
execute if score #mb_rule mb matches 29 run function minecraft_but:modes/random_laws/announce/slot_move
execute if score #mb_rule mb matches 30 run function minecraft_but:modes/random_laws/announce/first_slot
execute if score #mb_rule mb matches 31 run function minecraft_but:modes/random_laws/announce/center_slot
execute if score #mb_rule mb matches 32 run function minecraft_but:modes/random_laws/announce/shield
execute if score #mb_rule mb matches 33 run function minecraft_but:modes/random_laws/announce/sword
execute if score #mb_rule mb matches 34 run function minecraft_but:modes/random_laws/announce/axe
execute if score #mb_rule mb matches 35 run function minecraft_but:modes/random_laws/announce/pickaxe
execute if score #mb_rule mb matches 36 run function minecraft_but:modes/random_laws/announce/bow
execute if score #mb_rule mb matches 37 run function minecraft_but:modes/random_laws/announce/food
execute if score #mb_rule mb matches 38 run function minecraft_but:modes/random_laws/announce/blocks
execute if score #mb_rule mb matches 39 run function minecraft_but:modes/random_laws/announce/stack
execute if score #mb_rule mb matches 40 run function minecraft_but:modes/random_laws/announce/free_slot
execute if score #mb_rule mb matches 41 run function minecraft_but:modes/random_laws/announce/health
execute if score #mb_rule mb matches 42 run function minecraft_but:modes/random_laws/announce/hunger
execute if score #mb_rule mb matches 43 run function minecraft_but:modes/random_laws/announce/height
execute if score #mb_rule mb matches 44 run function minecraft_but:modes/random_laws/announce/depth
execute if score #mb_rule mb matches 45 run function minecraft_but:modes/random_laws/announce/edge
execute if score #mb_rule mb matches 46 run function minecraft_but:modes/random_laws/announce/grass
execute if score #mb_rule mb matches 47 run function minecraft_but:modes/random_laws/announce/stone
execute if score #mb_rule mb matches 48 run function minecraft_but:modes/random_laws/announce/wood
execute if score #mb_rule mb matches 49 run function minecraft_but:modes/random_laws/announce/sky
execute if score #mb_rule mb matches 50 run function minecraft_but:modes/random_laws/announce/roof
execute if score #mb_sound mb matches 1 run execute as @a[tag=mb_member] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5
