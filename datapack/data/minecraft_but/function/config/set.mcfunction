execute unless score #mb_state mb matches 0..1 run return run tellraw @s "Ação indisponível nesta fase."
scoreboard players reset #mb_candidate mb
$scoreboard players set #mb_candidate mb $(value)
data remove storage minecraft_but:meta key
$data modify storage minecraft_but:meta key set value "$(key)"
execute if data storage minecraft_but:meta {key:"prep"} run return run function minecraft_but:config/value/prep
execute if data storage minecraft_but:meta {key:"interval"} run return run function minecraft_but:config/value/interval
execute if data storage minecraft_but:meta {key:"warning"} run return run function minecraft_but:config/value/warning
execute if data storage minecraft_but:meta {key:"initial"} run return run function minecraft_but:config/value/initial
execute if data storage minecraft_but:meta {key:"step"} run return run function minecraft_but:config/value/step
execute if data storage minecraft_but:meta {key:"minimum"} run return run function minecraft_but:config/value/minimum
execute if data storage minecraft_but:meta {key:"capacity"} run return run function minecraft_but:config/value/capacity
execute if data storage minecraft_but:meta {key:"grace"} run return run function minecraft_but:config/value/grace
execute if data storage minecraft_but:meta {key:"spacing"} run return run function minecraft_but:config/value/spacing
execute if data storage minecraft_but:meta {key:"group_size"} run return run function minecraft_but:config/value/group_size
execute if data storage minecraft_but:meta {key:"stacks"} run return run function minecraft_but:config/value/stacks
execute if data storage minecraft_but:meta {key:"amount"} run return run function minecraft_but:config/value/amount
execute if data storage minecraft_but:meta {key:"percent"} run return run function minecraft_but:config/value/percent
execute if data storage minecraft_but:meta {key:"reach"} run return run function minecraft_but:config/value/reach
execute if data storage minecraft_but:meta {key:"cooldown"} run return run function minecraft_but:config/value/cooldown
tellraw @s "Chave inválida."
