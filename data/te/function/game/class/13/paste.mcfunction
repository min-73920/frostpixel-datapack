data remove storage temp: temp
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid

execute run function te:game/class/13/paste_2 with storage temp: temp
