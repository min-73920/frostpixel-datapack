execute store result storage temp: temp.r int 1 run scoreboard players get @s passive3_count
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
execute at @s run function te:game/class/12/bucket2 with storage temp: temp
