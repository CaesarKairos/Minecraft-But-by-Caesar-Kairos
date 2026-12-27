scoreboard players set #mb_hidden mb 1
scoreboard players set #mb_alert mb 5
execute if score #mb_quick mb matches 0 run execute store result score #mb_left mb run random value 60..300
execute if score #mb_quick mb matches 1 run execute store result score #mb_left mb run random value 10..20
