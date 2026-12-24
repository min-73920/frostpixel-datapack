scoreboard players set @s cow_milk 0
effect give @s regeneration 5 1 true
effect give @s resistance 5 0 true
effect give @s saturation 10 10 true
execute at @s if score @s class_id matches 12 run function te:game/class/get_team
execute at @s if score @s class_id matches 12 if score @s passive2_ct matches 1.. run return 0
execute at @s if score @s class_id matches 12 run function te:game/class/12/passive2_2 with storage temp: temp
