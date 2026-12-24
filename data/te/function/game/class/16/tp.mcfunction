$execute as @e[tag=mole_skill,scores={pet_owner_uid=$(uid)}] run tp @s @a[scores={uid=$(uid)},limit=1]
$execute if score @s skill_ct matches 10 run tp @s @e[tag=mole_skill,scores={pet_owner_uid=$(uid)},limit=1]


$execute if score @s skill_ct matches 1 run tp @s @e[tag=mole_skill,scores={pet_owner_uid=$(uid)},limit=1]
execute if score @s skill_ct matches 1 run return 0

$execute as @e[tag=mole_skill,scores={pet_owner_uid=$(uid)}] run tp @s @a[scores={uid=$(uid)},limit=1]
scoreboard players set $strength player_motion.api.launch 2900
$execute as @e[tag=mole_skill,scores={pet_owner_uid=$(uid)}] at @s rotated ~ ~ as @a[scores={uid=$(uid)},limit=1] run function player_motion:api/launch_looking

function te:game/class/16/skill2 with storage temp: temp

execute at @s run item modify entity @s saddle te:set_mol_dig
execute at @s positioned ^ ^ ^1 run summon armor_stand ~ ~ ~ {Marker:1b,Invisible:1b,Small:1b,equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:enchantments":{"mol_dig":1}}}},Tags:[killat0]}
