execute if entity @s[tag=!ren_skill2] run return 0
tag @s remove ren_skill2
execute if score @s charge < @s max_rc_energy2 run return 0
execute if score @s passive_ct matches 1.. run return 0
execute if score @s charge >= @s max_rc_energy2 run scoreboard players operation @s charge -= @s max_rc_energy2
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
tag @e remove this
tag @s add this
execute at @s anchored eyes positioned ^ ^ ^0.01 run function te:game/class/18/grappling_hook with storage temp: temp
tag @e remove this
execute at @s run playsound minecraft:entity.iron_golem.death master @a ~ ~ ~ 1 2

scoreboard players set @s passive_ct 300
execute at @s store result score @s class_temporary_0 run data get entity @s Pos[0] 1000
execute at @s store result score @s class_temporary_1 run data get entity @s Pos[1] 1000
execute at @s store result score @s class_temporary_2 run data get entity @s Pos[2] 1000
