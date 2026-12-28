execute if score #mb_count mb matches 0 run tellraw @a[tag=mb_member] "Empate."
execute if score #mb_mode mb matches 6..7 if score #mb_count mb matches 1.. run function minecraft_but:core/pairs/winner
execute if score #mb_mode mb matches 1..5 if score #mb_count mb matches 1 run tellraw @a[tag=mb_member] ["Vitória de ", {"selector": "@a[tag=mb_live]"}]
tellraw @a[tag=mb_member] ["Duração em ticks: ", {"score": {"name": "#mb_elapsed", "objective": "mb"}}, " | Rodadas: ", {"score": {"name": "#mb_round", "objective": "mb"}}]
function minecraft_but:core/end
