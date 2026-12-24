execute if score @s passive_ct matches 1 run scoreboard players remove @s attack_damage_percent 85
execute if score @s passive_ct matches 1 run tag @s remove hbr_strength

execute if score @s passive2_count matches 3.. run function te:game/class/3/passive2
