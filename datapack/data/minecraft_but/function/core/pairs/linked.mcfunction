$execute as @a[tag=mb_live,scores={mb_id=$(partner)},limit=1] if score @s mb_session = #mb_session mb run function minecraft_but:core/pairs/propagate
