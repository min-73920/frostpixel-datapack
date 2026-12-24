execute if score @s iron_ore matches 1.. run function te:game/class/14/gathering
execute if score @s coal_ore matches 1.. run function te:game/class/14/gathering

execute as @e[tag=blaze_fire] at @s run particle flame ~ ~ ~ 0 0 0 0 1

execute if score @s skill_ct matches 35 at @s run playsound minecraft:entity.blaze.ambient master @a ~ ~ ~ 1 1
execute if score @s skill_ct matches 15 at @s run function te:game/class/14/summon_fb
execute if score @s skill_ct matches 8 at @s run function te:game/class/14/summon_fb
execute if score @s skill_ct matches 1 at @s run function te:game/class/14/summon_fb
