execute unless score #mb_state mb matches 6 run return run tellraw @s "Ação indisponível nesta fase."
execute if data storage minecraft_but:vault blocked run return run tellraw @s "Conflito no cofre. Confira o registro de recuperação antes de continuar."
execute if entity @e[type=item_display,tag=mb_buffer] run kill @e[type=item_display,tag=mb_buffer]
data remove storage minecraft_but:round record
data remove storage minecraft_but:round expected
data remove storage minecraft_but:round verify
function minecraft_but:core/end
