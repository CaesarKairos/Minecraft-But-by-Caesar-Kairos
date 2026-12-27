execute unless score #mb_state mb matches 6 run return run tellraw @s "Ação indisponível nesta fase."
execute if entity @e[type=item_display,tag=mb_buffer] run kill @e[type=item_display,tag=mb_buffer]
data remove storage minecraft_but:round record
data remove storage minecraft_but:round expected
data remove storage minecraft_but:round verify
function minecraft_but:core/end
