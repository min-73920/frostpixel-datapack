scoreboard players reset @s steak
execute if score @s passive2_ct matches 1.. run return 0
scoreboard players set @s passive2_ct 120
effect give @s regeneration 3 1 true
function te:game/class/get_team
execute at @s run function te:game/class/7/remove_food with storage temp: temp