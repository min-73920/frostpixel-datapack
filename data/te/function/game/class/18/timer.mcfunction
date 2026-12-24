execute as @e[tag=grappling_hook] run data merge entity @s {Air:300}


# grappling_hook
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
function te:game/class/18/grappling_hook_arrow_tick with storage temp: temp

execute if score @s passive_ct matches ..280 if score @s passive_count matches 1.. if data entity @s {OnGround:1b} run scoreboard players remove @s passive_count 1
execute if score @s passive_ct matches ..280 if score @s passive_count matches 1.. if data entity @s {OnGround:1b} run attribute @s fall_damage_multiplier base reset
