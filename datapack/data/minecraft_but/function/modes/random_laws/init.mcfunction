scoreboard objectives add mb_jump minecraft.custom:minecraft.jump
scoreboard objectives add mb_sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add mb_crouch minecraft.custom:minecraft.sneak_time
scoreboard objectives add mb_no_damage minecraft.custom:minecraft.damage_dealt
scoreboard objectives add mb_drop minecraft.custom:minecraft.drop
scoreboard objectives add mb_chest minecraft.custom:minecraft.open_chest
scoreboard objectives add mb_hurt minecraft.custom:minecraft.damage_taken
scoreboard objectives add mb_fall minecraft.custom:minecraft.fall_one_cm
scoreboard objectives add mb_crafting minecraft.custom:minecraft.interact_with_crafting_table
scoreboard objectives add mb_furnace minecraft.custom:minecraft.interact_with_furnace
scoreboard objectives add mb_swim minecraft.custom:minecraft.swim_one_cm
scoreboard objectives add mb_boat minecraft.custom:minecraft.boat_one_cm
scoreboard objectives add mb_consume dummy
scoreboard objectives add mb_place dummy
scoreboard objectives add mb_slot dummy
scoreboard objectives add mb_change dummy
scoreboard objectives add mb_measure dummy
scoreboard players set #mb_allow_jump mb 1
scoreboard players set #mb_allow_sprint mb 1
scoreboard players set #mb_allow_crouch mb 1
scoreboard players set #mb_allow_empty_hand mb 1
scoreboard players set #mb_allow_no_armor mb 1
scoreboard players set #mb_allow_no_damage mb 1
scoreboard players set #mb_allow_dry mb 1
scoreboard players set #mb_allow_move mb 1
scoreboard players set #mb_allow_drop mb 1
scoreboard players set #mb_allow_ground mb 1
scoreboard players set #mb_allow_chest mb 1
scoreboard players set #mb_allow_hold mb 1
scoreboard players set #mb_allow_hurt mb 1
scoreboard players set #mb_allow_offhand mb 1
scoreboard players set #mb_allow_fire mb 1
scoreboard players set #mb_allow_fall mb 1
scoreboard players set #mb_allow_crafting mb 1
scoreboard players set #mb_allow_furnace mb 1
scoreboard players set #mb_allow_swim mb 1
scoreboard players set #mb_allow_boat mb 1
scoreboard players set #mb_allow_consume mb 1
scoreboard players set #mb_allow_place mb 1
scoreboard players set #mb_allow_near mb 1
scoreboard players set #mb_allow_alone mb 1
scoreboard players set #mb_allow_look_down mb 1
scoreboard players set #mb_allow_look_up mb 1
scoreboard players set #mb_allow_turn mb 1
scoreboard players set #mb_allow_slot_lock mb 1
scoreboard players set #mb_allow_slot_move mb 1
scoreboard players set #mb_allow_first_slot mb 1
scoreboard players set #mb_allow_center_slot mb 1
scoreboard players set #mb_allow_shield mb 1
scoreboard players set #mb_allow_sword mb 1
scoreboard players set #mb_allow_axe mb 1
scoreboard players set #mb_allow_pickaxe mb 1
scoreboard players set #mb_allow_bow mb 1
scoreboard players set #mb_allow_food mb 1
scoreboard players set #mb_allow_blocks mb 1
scoreboard players set #mb_allow_stack mb 1
scoreboard players set #mb_allow_free_slot mb 1
scoreboard players set #mb_allow_health mb 1
scoreboard players set #mb_allow_hunger mb 1
scoreboard players set #mb_allow_height mb 1
scoreboard players set #mb_allow_depth mb 1
scoreboard players set #mb_allow_edge mb 1
scoreboard players set #mb_allow_grass mb 1
scoreboard players set #mb_allow_stone mb 1
scoreboard players set #mb_allow_wood mb 1
scoreboard players set #mb_allow_sky mb 1
scoreboard players set #mb_allow_roof mb 1
scoreboard players set #mb_enabled mb 50
execute unless score #mb_spacing mb matches 1.. run scoreboard players set #mb_spacing mb 8
execute unless score #mb_grace mb matches 1.. run scoreboard players set #mb_grace mb 5
execute if score #mb_grace mb >= #mb_interval mb run scoreboard players set #mb_grace mb 1
execute if score #mb_capacity mb matches 20 run scoreboard players set #mb_capacity mb 500
scoreboard players set #mb_rule mb 0
scoreboard players set #mb_grace_ticks mb 0
data modify storage minecraft_but:meta laws set value 1b
data modify storage minecraft_but:meta catalog50 set value 1b
