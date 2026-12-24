data remove storage temp: temp
function te:game/class/get_team
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
function te:game/class/6/leap_damage2 with storage temp: temp