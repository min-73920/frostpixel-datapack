tag @e remove new
summon block_display ~ ~ ~ {Tags:[killat0,new]}
data modify entity @e[tag=new,limit=1] Rotation set from entity @s Rotation
tag @e remove me
tag @s add me
execute as @e[tag=new] at @s run function te:game/class/11/bond_line_particle_start_detect with storage temp: temp
tag @e remove new
tag @e remove me
