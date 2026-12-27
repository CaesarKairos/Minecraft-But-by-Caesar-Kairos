scoreboard objectives add mb_jump minecraft.custom:minecraft.jump
scoreboard objectives add mb_sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add mb_crouch minecraft.custom:minecraft.sneak_time
scoreboard objectives add mb_no_damage minecraft.custom:minecraft.damage_dealt
scoreboard objectives add mb_drop minecraft.custom:minecraft.drop
scoreboard objectives add mb_climb minecraft.custom:minecraft.climb_one_cm
scoreboard objectives add mb_chest minecraft.custom:minecraft.open_chest
scoreboard objectives add mb_sleep minecraft.custom:minecraft.sleep_in_bed
scoreboard objectives add mb_hurt minecraft.custom:minecraft.damage_taken
scoreboard objectives add mb_fall minecraft.custom:minecraft.fall_one_cm
scoreboard players set #mb_allow_jump mb 1
scoreboard players set #mb_allow_sprint mb 1
scoreboard players set #mb_allow_crouch mb 1
scoreboard players set #mb_allow_empty_hand mb 1
scoreboard players set #mb_allow_no_armor mb 1
scoreboard players set #mb_allow_no_damage mb 1
scoreboard players set #mb_allow_dry mb 1
scoreboard players set #mb_allow_move mb 1
scoreboard players set #mb_allow_drop mb 1
scoreboard players set #mb_allow_climb mb 1
scoreboard players set #mb_allow_chest mb 1
scoreboard players set #mb_allow_sleep mb 1
scoreboard players set #mb_allow_hurt mb 1
scoreboard players set #mb_allow_offhand mb 1
scoreboard players set #mb_allow_fire mb 1
scoreboard players set #mb_allow_fall mb 1
scoreboard players set #mb_enabled mb 16
execute unless score #mb_spacing mb matches 1.. run scoreboard players set #mb_spacing mb 8
execute unless score #mb_grace mb matches 1.. run scoreboard players set #mb_grace mb 5
execute if score #mb_grace mb >= #mb_interval mb run scoreboard players set #mb_grace mb 1
execute if score #mb_capacity mb matches 20 run scoreboard players set #mb_capacity mb 500
scoreboard players set #mb_rule mb 0
scoreboard players set #mb_grace_ticks mb 0
data modify storage minecraft_but:meta laws set value 1b
