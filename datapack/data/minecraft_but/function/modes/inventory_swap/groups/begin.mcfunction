scoreboard players set #mb_batching mb 1
scoreboard players set #mb_group_number mb 0
tag @a[tag=mb_live] add mb_pending
bossbar set minecraft_but:clock name [{"nbt":"mode","storage":"minecraft_but:meta"}," • GRUPOS"]
bossbar set minecraft_but:clock max 20
bossbar set minecraft_but:clock value 20
function minecraft_but:modes/inventory_swap/groups/next
