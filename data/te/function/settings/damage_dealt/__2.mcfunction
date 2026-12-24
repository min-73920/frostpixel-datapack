$execute as @a[scores={uid=$(uid)}] run scoreboard players add @s damage_dealt $(damage)
$execute as @a[scores={uid=$(uid)}] run scoreboard players add @s skill_damage_dealt $(damage)

tag @e remove this
$execute as @a[scores={uid=$(uid)}] run tag @s add this
function te:settings/assist/_
tag @e remove this

#say victim
#$execute as @a[scores={uid=$(uid)}] run say attacker