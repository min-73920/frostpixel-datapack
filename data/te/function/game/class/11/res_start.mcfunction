data remove storage temp: temp

execute if score @s phx_restime matches 60 store result score @s class_temporary_0 run data get entity @s Pos[0] 100
execute if score @s phx_restime matches 60 store result score @s class_temporary_1 run data get entity @s Pos[1] 100
execute if score @s phx_restime matches 60 store result score @s class_temporary_2 run data get entity @s Pos[2] 100
execute if score @s phx_restime matches 60 store result score @s class_temporary_3 run data get entity @s Rotation[0] 100
execute if score @s phx_restime matches 60 store result score @s class_temporary_4 run data get entity @s Rotation[1] 100


execute store result storage temp: temp.x double 0.01 run scoreboard players get @s class_temporary_0
execute store result storage temp: temp.y double 0.01 run scoreboard players get @s class_temporary_1
execute store result storage temp: temp.z double 0.01 run scoreboard players get @s class_temporary_2
execute store result storage temp: temp.yaw double 0.01 run scoreboard players get @s class_temporary_3
execute store result storage temp: temp.pitch double 0.01 run scoreboard players get @s class_temporary_4

function te:game/class/11/res_start2 with storage temp: temp
