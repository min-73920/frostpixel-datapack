execute if score @s passive2_count matches 1 run function te:game/class/11/resurrection_save

execute if score @s phx_restime matches 1.. run function te:game/class/11/res_start


execute as @s[scores={phx_restime=1..}] run scoreboard players remove @s phx_restime 1

execute as @e[tag=sunray] run data merge entity @s {Air:300}

execute as @e[tag=sunray] at @s run particle instant_effect{color:[1.000,0.529,0.702]} ~ ~ ~ 0 0 0 0 1 force


# sunray / crimson ray
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
function te:game/class/11/sunray_arrow_tick with storage temp: temp

