data remove storage temp: temp
execute store result storage temp: temp.yaw int 0.01 run scoreboard players get @s dread_yaw
execute store result storage temp: temp.pitch int 0.01 run scoreboard players get @s dread_pitch
execute on origin run function te:game/class/get_team
execute at @s unless block ~ ~ ~ #te:real_air unless block ~ ~ ~ ladder unless entity @s[tag=used] run function te:game/class/8/explode with storage temp: temp

function te:game/class/8/dread_skull2 with storage temp: temp
data merge entity @s {Motion:[0,0,0]}



