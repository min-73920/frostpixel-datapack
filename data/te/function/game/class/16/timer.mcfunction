execute if score @s mine_dirt matches 1.. run function te:game/class/16/passive1
execute if score @s mine_gravel matches 1.. run function te:game/class/16/passive1
execute if score @s mine_sand matches 1.. run function te:game/class/16/passive1
execute if score @s mine_grass_block matches 1.. run function te:game/class/16/passive1
execute if score @s mine_dirt_path matches 1.. run function te:game/class/16/passive1
execute if score @s mine_farmland matches 1.. run function te:game/class/16/passive1
execute if score @s mine_clay matches 1.. run function te:game/class/16/passive1
execute if score @s mine_snow matches 1.. run function te:game/class/16/passive1
execute if score @s mine_snow_block matches 1.. run function te:game/class/16/passive1
execute if score @s mine_coarse_dirt matches 1.. run function te:game/class/16/passive1

execute if score @s cookie matches 1.. run function te:game/class/16/passive2
execute if score @s apple matches 1.. run function te:game/class/16/passive2
execute if score @s pumpkin_pie matches 1.. run function te:game/class/16/passive2


execute if score @s skill_ct matches 1.. at @s run function te:game/class/16/skill

execute if score @s skill_ct matches 1 at @s run attribute @s gravity base reset

#execute if score @s shovel_rc matches 1.. run function te:game/class/rc
#execute if score @s shovel_rc matches 1.. run scoreboard players reset @s shovel_rc