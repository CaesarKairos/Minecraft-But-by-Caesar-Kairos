scoreboard players set #mb_state mb 3
tag @a[tag=mb_batch] remove mb_pending
tag @a[tag=mb_batch] remove mb_batch
execute unless entity @a[tag=mb_live,tag=mb_pending] run return run function minecraft_but:modes/inventory_swap/groups/finish
scoreboard players set #mb_group_wait mb 20
bossbar set minecraft_but:clock value 20
bossbar set minecraft_but:clock name [{"nbt": "mode", "storage": "minecraft_but:meta"}, " \u2022 Grupo ", {"score": {"name": "#mb_group_number", "objective": "mb"}}, " conclu\u00eddo \u2022 Pr\u00f3ximo em 1 s"]
