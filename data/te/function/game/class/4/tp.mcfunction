#$say $(w)
execute on vehicle run tag @s add this

data modify entity @e[tag=this,limit=1,sort=nearest] Rotation set from entity @s Rotation 


$execute if entity @s[tag=move.forward] on vehicle at @s rotated $(r0) $(r1) positioned ^ ^ ^$(w) if block ~ ~ ~ #te:real_air run tp @s ~ ~ ~
$execute if entity @s[tag=move.backward] on vehicle at @s rotated $(r0) $(r1) positioned ^ ^ ^-$(s) if block ~ ~ ~ #te:real_air run tp @s ~ ~ ~
$execute if entity @s[tag=move.left] on vehicle at @s rotated $(r0) $(r1) positioned ^$(a) ^ ^ if block ~ ~ ~ #te:real_air run tp @s ~ ~ ~
$execute if entity @s[tag=move.right] on vehicle at @s rotated $(r0) $(r1) positioned ^-$(d) ^ ^ if block ~ ~ ~ #te:real_air run tp @s ~ ~ ~

$execute if entity @s[tag=move.forward] on vehicle at @s rotated $(r0) $(r1) positioned ^ ^ ^$(w) unless block ~ ~ ~ #te:real_air if block ~ ~1 ~ #te:real_air run tp @s ~ ~ ~
$execute if entity @s[tag=move.backward] on vehicle at @s rotated $(r0) $(r1) positioned ^ ^ ^-$(s) unless block ~ ~ ~ #te:real_air if block ~ ~1 ~ #te:real_air run tp @s ~ ~ ~
$execute if entity @s[tag=move.left] on vehicle at @s rotated $(r0) $(r1) positioned ^$(a) ^ ^ unless block ~ ~ ~ #te:real_air if block ~ ~1 ~ #te:real_air run tp @s ~ ~ ~
$execute if entity @s[tag=move.right] on vehicle at @s rotated $(r0) $(r1) positioned ^-$(d) ^ ^ unless block ~ ~ ~ #te:real_air if block ~ ~1 ~ #te:real_air run tp @s ~ ~ ~

execute on vehicle at @s unless block ~ ~ ~ #te:real_air if block ~ ~1 ~ #te:real_air run tp @s ~ ~1 ~

execute on vehicle at @s unless block ~ ~ ~ #te:waterlava run data merge entity @s {Motion:[0.0,-1.0,0.0]}
execute on vehicle at @s unless block ~ ~ ~ #te:waterlava if predicate {  "condition": "minecraft:entity_properties",  "entity": "this",  "predicate": {"effects": {      "minecraft:slow_falling": {}    }}} run data merge entity @s {Motion:[0.0,-0.2,0.0]}

execute on vehicle run tag @s remove this
tag @s remove move.forward
tag @s remove move.backward
tag @s remove move.left
tag @s remove move.right
