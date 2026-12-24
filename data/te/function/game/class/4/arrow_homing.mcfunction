$execute at @s positioned ~-4 ~-4 ~-4 unless entity @a[team=!$(team),gamemode=survival,dx=8,dy=8,dz=8] run return 0
$execute at @s positioned ~-4 ~-4 ~-4 as @a[team=!$(team),gamemode=survival,dx=8,dz=8,dy=8,limit=1,sort=nearest] at @s anchored eyes positioned ^ ^ ^0.001 run summon block_display ~ ~-0.5 ~ {Tags:[killat0,arrow_target]}
execute at @s run rotate @s facing entity @e[tag=arrow_target,limit=1,sort=nearest]
execute at @s run function te:game/class/4/arrow_motion
kill @e[tag=arrow_target]