tellraw @s ["Modo: ", {"nbt": "mode", "storage": "minecraft_but:meta"}, " | Fase: ", {"score": {"name": "#mb_state", "objective": "mb"}}, " | Jogadores: ", {"score": {"name": "#mb_count", "objective": "mb"}}, " | Rodadas: ", {"score": {"name": "#mb_round", "objective": "mb"}}, " | Diâmetro: ", {"score": {"name": "#mb_size", "objective": "mb"}}]
function minecraft_but:config/show
execute if data storage minecraft_but:meta rule run tellraw @s ["Lei: ", {"nbt": "rule", "storage": "minecraft_but:meta"}]
