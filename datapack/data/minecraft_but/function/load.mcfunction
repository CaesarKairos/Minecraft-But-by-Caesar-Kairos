execute unless data storage minecraft_but:meta ready run function minecraft_but:init
execute unless data storage minecraft_but:meta exclusions run function minecraft_but:core/exclusions
execute unless data storage minecraft_but:meta v7 run function minecraft_but:core/upgrade7
execute unless data storage minecraft_but:meta v6 run function minecraft_but:core/upgrade6
execute unless data storage minecraft_but:meta surprise run function minecraft_but:core/surprise_init
execute unless data storage minecraft_but:meta laws run function minecraft_but:modes/random_laws/init
execute unless data storage minecraft_but:meta catalog50 run function minecraft_but:modes/random_laws/upgrade
execute unless data storage minecraft_but:meta groups run function minecraft_but:modes/inventory_swap/groups/init
execute if score #mb_state mb matches 3 if score #mb_mode mb matches 3 run function minecraft_but:modes/random_laws/baseline
execute if score #mb_state mb matches 3..4 unless score #mb_alert mb matches 1.. run scoreboard players operation #mb_alert mb = #mb_warning mb
execute if score #mb_state mb matches 6 run tellraw @a[tag=mb_live] "Recuperação pendente. Consulte o registro minecraft_but:round record."
