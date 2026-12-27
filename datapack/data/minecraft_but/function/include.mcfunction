execute unless score #mb_state mb matches 1..4 run return run tellraw @s "Ação indisponível nesta fase."
execute unless entity @s[type=player] run return run tellraw @s "Use /execute as <jogador> run function minecraft_but:include"
scoreboard players reset @s mb_excluded
tellraw @s "Exclusão removida. Use /trigger mb_join nas inscrições ou /trigger mb_watch durante o jogo."
