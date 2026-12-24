$execute as @a[distance=..3,tag=!me,tag=!target,team=$(team),sort=nearest,limit=1] unless score @s class_id matches 11 if entity @a[tag=target_1] if entity @a[tag=target_2] if entity @a[tag=target_3] unless entity @a[tag=target_4] run tag @s add target_4
$execute as @a[distance=..3,tag=!me,tag=!target,team=$(team),sort=nearest,limit=1] unless score @s class_id matches 11 if entity @a[tag=target_1] if entity @a[tag=target_2] unless entity @a[tag=target_3] run tag @s add target_3
$execute as @a[distance=..3,tag=!me,tag=!target,team=$(team),sort=nearest,limit=1] unless score @s class_id matches 11 if entity @a[tag=target_1] unless entity @a[tag=target_2] run tag @s add target_2
$execute as @a[distance=..3,tag=!me,tag=!target,team=$(team),sort=nearest,limit=1] unless score @s class_id matches 11 unless entity @a[tag=target_1] run tag @s add target_1

execute as @a[tag=!target,tag=target_1] run tag @s add target
execute as @a[tag=!target,tag=target_2] run tag @s add target
execute as @a[tag=!target,tag=target_3] run tag @s add target
execute as @a[tag=!target,tag=target_4] run tag @s add target
execute if entity @s[distance=..1] positioned ^ ^ ^0.25 run function te:game/class/11/bond_line_particle_detect
