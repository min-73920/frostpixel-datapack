$execute at @s run rotate @s facing entity @a[scores={uid=$(target_uid)},limit=1]
execute at @s run tp @s ^ ^ ^0.6

$execute at @s if entity @s[tag=!used] if entity @a[scores={uid=$(target_uid)},limit=1,distance=..1] run function te:game/class/20/parrot_damage with storage temp: temp

