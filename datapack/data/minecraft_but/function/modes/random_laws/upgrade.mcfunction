scoreboard objectives add mb_crafting minecraft.custom:minecraft.interact_with_crafting_table
scoreboard objectives add mb_furnace minecraft.custom:minecraft.interact_with_furnace
scoreboard objectives add mb_swim minecraft.custom:minecraft.swim_one_cm
scoreboard objectives add mb_boat minecraft.custom:minecraft.boat_one_cm
scoreboard objectives add mb_consume dummy
scoreboard objectives add mb_place dummy
scoreboard objectives add mb_slot dummy
scoreboard objectives add mb_change dummy
scoreboard objectives add mb_measure dummy
scoreboard players set #mb_allow_ground mb 1
scoreboard players set #mb_allow_hold mb 1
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
scoreboard players set #mb_enabled mb 0
execute if score #mb_allow_jump mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_sprint mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_crouch mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_empty_hand mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_no_armor mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_no_damage mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_dry mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_move mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_drop mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_ground mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_chest mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_hold mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_hurt mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_offhand mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_fire mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_fall mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_crafting mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_furnace mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_swim mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_boat mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_consume mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_place mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_near mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_alone mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_look_down mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_look_up mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_turn mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_slot_lock mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_slot_move mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_first_slot mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_center_slot mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_shield mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_sword mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_axe mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_pickaxe mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_bow mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_food mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_blocks mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_stack mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_free_slot mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_health mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_hunger mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_height mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_depth mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_edge mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_grass mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_stone mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_wood mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_sky mb matches 1 run scoreboard players add #mb_enabled mb 1
execute if score #mb_allow_roof mb matches 1 run scoreboard players add #mb_enabled mb 1
scoreboard objectives remove mb_climb
scoreboard objectives remove mb_sleep
data modify storage minecraft_but:meta catalog50 set value 1b
