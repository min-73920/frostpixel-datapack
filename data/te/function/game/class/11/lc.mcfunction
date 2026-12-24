execute if entity @s[tag=!phx_skill2] run return 0
tag @s remove phx_skill2
execute if score @s charge < @s max_rc_energy2 run return 0
execute if score @s charge >= @s max_rc_energy2 run scoreboard players operation @s charge -= @s max_rc_energy2
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
tag @e remove this
tag @s add this
execute at @s anchored eyes positioned ^ ^ ^0.01 run function te:game/class/11/sunray with storage temp: temp
tag @e remove this
 
execute if score @s eps_start_count matches 2.. run scoreboard players set @s eps_start_count 2
scoreboard players remove @s eps_start_count 1
