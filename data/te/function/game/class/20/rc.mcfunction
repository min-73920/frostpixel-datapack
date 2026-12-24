# RC 
execute if entity @s[tag=!pir_skill] run return 0
tag @s remove pir_skill

execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s skill_ct 0

execute at @s run playsound entity.generic.explode master @a ~ ~ ~ 1 2

function te:game/class/20/summon_skull