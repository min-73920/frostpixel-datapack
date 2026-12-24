$execute as @a[scores={uid=$(uid)}] run scoreboard players operation @s damage_dealt += #temp_hp temporary

$execute if entity @s[tag=damagedealt.melee] as @a[scores={uid=$(uid)}] run scoreboard players operation @s melee_damage_dealt += #temp_hp temporary
$execute if entity @s[tag=damagedealt.melee] as @a[scores={uid=$(uid)}] run scoreboard players operation @s wer_damage_dealt += #temp_hp temporary

$execute if entity @s[tag=damagedealt.bow] as @a[scores={uid=$(uid)}] run scoreboard players operation @s bow_damage_dealt += #temp_hp temporary


tag @e remove this
$execute as @a[scores={uid=$(uid)}] run tag @s add this
function te:settings/assist/_
tag @e remove this
