scoreboard players reset @s carrot_rc
execute if score @s passive_count matches 1.. run tellraw @s {"color":"gray","text":"複数人にhaloを渡すことはできません。"}
execute if score @s passive_count matches 1.. run return 0
tag @e remove gave_halo
tag @e remove me
tag @s add me
function te:game/class/get_team
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
execute at @s if entity @s[tag=!gave_halo] positioned ^ ^ ^1 run function te:game/class/13/halo/give2 with storage temp: temp
execute at @s if entity @s[tag=!gave_halo] positioned ^ ^ ^2 run function te:game/class/13/halo/give2 with storage temp: temp
execute at @s if entity @s[tag=!gave_halo] positioned ^ ^ ^3 run function te:game/class/13/halo/give2 with storage temp: temp
execute at @s if entity @s[tag=!gave_halo] positioned ^ ^ ^4 run function te:game/class/13/halo/give2 with storage temp: temp
tag @e remove gave_halo
tag @e remove me
