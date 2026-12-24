tag @e remove new
tag @e remove new2
execute summon arrow run data merge entity @s {Tags:[sunray,new,"detected"],damage:0}
summon block_display ~ ~ ~ {Tags:[sunray_entity,new2]}
$scoreboard players set @e[tag=new] pet_owner_uid $(uid)
$scoreboard players set @e[tag=new2] pet_owner_uid $(uid)
execute as @e[tag=new2] run ride @s mount @e[tag=new,limit=1]
execute as @e[tag=new] run data modify entity @s Rotation set from entity @a[tag=this,limit=1] Rotation
execute positioned 0.0 0.0 0.0 run summon minecraft:block_display ^ ^ ^2.5 {Tags:["sunray_motion","killat0"]}
execute as @e[tag=new] run data modify entity @s Motion set from entity @e[tag=sunray_motion,limit=1] Pos
kill @e[tag=sunray_motion]
execute as @e[tag=new] run data modify entity @s Owner set from entity @a[tag=this,limit=1] UUID
execute if entity @a[tag=this,limit=1,team=blue] run tag @e[tag=new] add team-blue
execute if entity @a[tag=this,limit=1,team=red] run tag @e[tag=new] add team-red
execute if entity @a[tag=this,limit=1,team=green] run tag @e[tag=new] add team-green
execute if entity @a[tag=this,limit=1,team=yellow] run tag @e[tag=new] add team-yellow

execute if entity @a[tag=this,limit=1,team=blue] run tag @e[tag=new2] add team-blue
execute if entity @a[tag=this,limit=1,team=red] run tag @e[tag=new2] add team-red
execute if entity @a[tag=this,limit=1,team=green] run tag @e[tag=new2] add team-green
execute if entity @a[tag=this,limit=1,team=yellow] run tag @e[tag=new2] add team-yellow

execute as @e[tag=new,limit=1] store result score @s phx_arrow_motion0 run data get entity @s Motion[0] 1000
execute as @e[tag=new,limit=1] store result score @s phx_arrow_motion1 run data get entity @s Motion[1] 1000
execute as @e[tag=new,limit=1] store result score @s phx_arrow_motion2 run data get entity @s Motion[2] 1000


tag @e remove new
tag @e remove new2
