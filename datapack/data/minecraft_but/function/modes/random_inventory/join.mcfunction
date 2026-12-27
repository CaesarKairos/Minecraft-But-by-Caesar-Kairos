tag @s add mb_consent
function minecraft_but:core/join
execute unless entity @s[tag=mb_member] run tag @s remove mb_consent
