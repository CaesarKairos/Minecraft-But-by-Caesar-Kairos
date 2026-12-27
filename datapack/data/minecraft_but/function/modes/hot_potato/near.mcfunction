$tag @a[tag=mb_live,tag=!mb_curse,scores={mb_cd=0},distance=..$(reach),sort=nearest,limit=1] add mb_receiver
execute if entity @a[tag=mb_live,tag=mb_receiver,tag=!mb_curse,scores={mb_cd=0},limit=1] run function minecraft_but:modes/hot_potato/pass
