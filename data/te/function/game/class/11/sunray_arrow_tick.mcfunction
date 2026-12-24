$execute as @e[tag=sunray,scores={pet_owner_uid=$(uid)},limit=1] if entity @s[tag=team-blue] run data modify storage temp: temp.team set value blue
$execute as @e[tag=sunray,scores={pet_owner_uid=$(uid)},limit=1] if entity @s[tag=team-yellow] run data modify storage temp: temp.team set value yellow
$execute as @e[tag=sunray,scores={pet_owner_uid=$(uid)},limit=1] if entity @s[tag=team-red] run data modify storage temp: temp.team set value red
$execute as @e[tag=sunray,scores={pet_owner_uid=$(uid)},limit=1] if entity @s[tag=team-green] run data modify storage temp: temp.team set value green

$execute as @e[tag=sunray,scores={pet_owner_uid=$(uid)},limit=1] at @s run function te:game/class/11/check_sunray with storage temp: temp

# sun ray
$execute as @e[tag=sunray,scores={pet_owner_uid=$(uid)},limit=1] if data entity @s {inGround:1b} run function te:game/class/11/inground with storage temp: temp

# crimson ray
$execute as @e[tag=sunray_entity,scores={pet_owner_uid=$(uid)},limit=1] run function te:game/class/11/crimson_ray with storage temp: temp
