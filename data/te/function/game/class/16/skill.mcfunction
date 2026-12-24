function te:game/class/get_team
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
execute at @s run function te:game/class/16/tp with storage temp: temp




execute at @s run playsound item.shield.break master @a ~ ~ ~ 1 1.5
