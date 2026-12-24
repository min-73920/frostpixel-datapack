$execute as @e[tag=grappling_hook,scores={pet_owner_uid=$(uid)},limit=1] if entity @s[tag=team-blue] run data modify storage temp: temp.team set value blue
$execute as @e[tag=grappling_hook,scores={pet_owner_uid=$(uid)},limit=1] if entity @s[tag=team-yellow] run data modify storage temp: temp.team set value yellow
$execute as @e[tag=grappling_hook,scores={pet_owner_uid=$(uid)},limit=1] if entity @s[tag=team-red] run data modify storage temp: temp.team set value red
$execute as @e[tag=grappling_hook,scores={pet_owner_uid=$(uid)},limit=1] if entity @s[tag=team-green] run data modify storage temp: temp.team set value green

# grapp
$execute as @e[tag=grappling_hook,scores={pet_owner_uid=$(uid)},limit=1,tag=!used] if data entity @s {inGround:1b} run function te:game/class/18/inground with storage temp: temp


$execute as @e[tag=grappling_hook,scores={pet_owner_uid=$(uid)},limit=1,tag=!used] at @s if entity @a[scores={uid=$(uid)},distance=22..] run function te:game/class/18/inground with storage temp: temp
