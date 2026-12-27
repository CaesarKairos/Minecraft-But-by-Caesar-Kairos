scoreboard players set #mb_batching mb 0
scoreboard players set #mb_group_wait mb 0
tag @a[tag=mb_pending] remove mb_pending
tag @a[tag=mb_batch] remove mb_batch
data remove storage minecraft_but:args take
