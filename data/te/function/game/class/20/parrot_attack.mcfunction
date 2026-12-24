execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
function te:game/class/get_team
execute if score @s passive2_count matches 2 at @s run function te:game/class/20/parrot_lockon with storage temp: temp
execute if score @s passive2_count matches 3 at @s run function te:game/class/20/parrot_onguard with storage temp: temp
