execute if score @s passive2_ct matches 1 run scoreboard players remove @s attack_damage_percent 85
execute if score @s passive2_ct matches 1 run tag @s remove dre_strength

execute if score @s passive_count matches 4.. run function te:game/class/8/passive1


# skill
#execute as @e[tag=dread_skull] at @s run function te:game/class/8/dread_skull
