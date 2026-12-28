execute unless score #mb_count mb = #mb_expected mb run function minecraft_but:core/pairs/recount
execute if score #mb_duos mb matches 0 run return run function minecraft_but:core/result
execute if score #mb_practice mb matches 1 run return 0
execute if score #mb_duos mb matches 1 run return run function minecraft_but:core/result
