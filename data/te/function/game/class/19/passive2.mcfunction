# detect

execute store result score #now_hp temporary run scoreboard players get @s now_hp
execute store result score #prev_hp temporary run scoreboard players get @s prev_hp
scoreboard players operation #prev_hp temporary -= #now_hp temporary
#scoreboard players operation #prev_hp temporary *= #-1 temporary

execute if score #prev_hp temporary matches 1.. run scoreboard players operation @s class_temporary_0 += #prev_hp temporary

execute if score @s class_temporary_0 matches 1200.. run function te:game/class/19/passive2_2