# RC ただ実行するだけ
execute if entity @s[tag=!goat_skill] run return 0
execute if score @s charge matches ..29 run return 0

tag @s remove goat_skill

execute at @s run function te:game/class/21/skill_summon
execute if score @s charge matches 72.. run function te:game/class/21/rc72
execute if score @s charge matches 48..71 run function te:game/class/21/rc48
execute if score @s charge matches 30..47 run function te:game/class/21/rc30
scoreboard players reset #temp temporary

# 倍率用tempを作る
execute if score @s charge matches 1.. run scoreboard players operation #temp temporary = @s charge
execute if score @s charge matches 1.. run scoreboard players operation #temp temporary *= #15 temporary
execute if score @s charge matches 1.. run scoreboard players operation #temp temporary += #1000 temporary

# ダメージに倍率適用
execute if score @s charge matches 1.. run scoreboard players operation @n[tag=new] class_temporary_4 *= #temp temporary
execute if score @s charge matches 1.. run scoreboard players operation @n[tag=new] class_temporary_4 /= #1000 temporary

tag @e remove new
