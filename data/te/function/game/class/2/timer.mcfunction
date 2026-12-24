execute if score @s passive_count matches 3.. run function te:game/class/2/passive1
execute if score @s passive2_ct matches 200 run scoreboard players remove @s attack_damage_percent 75


execute if score @s passive2_ct matches 200.. at @s anchored eyes positioned ^ ^ ^0.01 run particle minecraft:angry_villager ~ ~.5 ~ 0 0 0 0 1

