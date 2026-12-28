scoreboard players operation #mb_winner mb = @a[tag=mb_live,limit=1] mb_group
tellraw @a[tag=mb_member] ["Vitória da dupla ", {"score": {"name": "#mb_winner", "objective": "mb"}}, " • ", {"selector": "@a[tag=mb_live]"}]
