execute store result storage temp: temp.range double 0.01 run scoreboard players get @s range
scoreboard players remove @s range 50
execute if entity @s[tag=crimson_ray] run scoreboard players remove @s range 25
function te:game/class/11/sunray_particle2 with storage temp: temp
execute if score @s range matches 0.. run function te:game/class/11/sunray_particle
