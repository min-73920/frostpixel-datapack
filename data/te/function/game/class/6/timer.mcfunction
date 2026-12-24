execute if score @s passive2_count matches 4.. if score @s passive2_ct matches 1.. run function te:game/class/6/passive2

execute as @a store result score @s rotation1 run data get entity @s Rotation[1]

execute if score @s skill_ct matches 15 run tag @s add leap

execute if entity @s[tag=leap] at @s if data entity @s {OnGround:1b} run function te:game/class/6/leap_damage