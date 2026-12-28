execute as @a[tag=mb_live,scores={mb_deposit=1},tag=mb_consent] if score @s mb_session = #mb_session mb run function minecraft_but:modes/shared_vault/deposit
execute if score #mb_state mb matches 6 run return 0
execute as @a[tag=mb_live,scores={mb_take=1},tag=mb_consent] if score @s mb_session = #mb_session mb run function minecraft_but:modes/shared_vault/take
scoreboard players reset @a[scores={mb_deposit=1..}] mb_deposit
scoreboard players reset @a[scores={mb_deposit=..-1}] mb_deposit
scoreboard players enable @a[tag=mb_live,tag=mb_consent] mb_deposit
scoreboard players reset @a[scores={mb_take=1..}] mb_take
scoreboard players reset @a[scores={mb_take=..-1}] mb_take
scoreboard players enable @a[tag=mb_live,tag=mb_consent] mb_take
