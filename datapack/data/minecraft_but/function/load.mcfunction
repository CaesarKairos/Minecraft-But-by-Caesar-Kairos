execute unless data storage minecraft_but:meta ready run function minecraft_but:init
execute unless data storage minecraft_but:meta exclusions run function minecraft_but:core/exclusions
execute if score #mb_state mb matches 6 run tellraw @a[tag=mb_live] "Recuperação pendente. Consulte docs/MODES.md."
