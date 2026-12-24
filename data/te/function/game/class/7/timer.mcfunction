execute if score @s passive_count matches 2.. run function te:game/class/7/passive1
execute if score @s steak matches 1.. run function te:game/class/7/passive2
execute if score @s passive2_ct matches 70 run effect clear @s regeneration

execute if score @s skill_ct matches 120 at @s run playsound minecraft:entity.wolf.whine master @a ~ ~ ~ 1 0.7
execute if score @s skill_ct matches 116 at @s run playsound minecraft:entity.wolf.whine master @a ~ ~ ~ 1 0.8
execute if score @s skill_ct matches 112 at @s run playsound minecraft:entity.wolf.whine master @a ~ ~ ~ 1 0.9

execute if score @s skill_ct matches 1 at @s run function te:game/class/7/skill_finish
