$tellraw @s ["Dupla ", {"score": {"name": "@s", "objective": "mb_group"}}, " • Parceiro: ", {"selector": "@a[tag=mb_member,scores={mb_id=$(partner)},limit=1]"}]
