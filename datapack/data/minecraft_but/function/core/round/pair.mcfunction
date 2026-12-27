scoreboard players add #mb_order mb 1
scoreboard players operation @s mb_order = #mb_order mb
scoreboard players operation @s mb_last = #mb_previous_id mb
scoreboard players operation #mb_previous_id mb = @s mb_id
