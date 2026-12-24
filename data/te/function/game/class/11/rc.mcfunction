# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if entity @s[tag=!phx_skill] run return 0
tag @e remove target
tag @e remove target_1
tag @e remove target_2
tag @e remove target_3
tag @e remove target_4
tag @s remove phx_skill

execute at @s anchored eyes positioned ^ ^ ^0.01 run function te:game/class/11/phx_bond_detect with storage temp: temp
execute unless entity @a[tag=target] run tellraw @s [{"bold":false,"color":"red","italic":false,"text":"対象が見つかりませんでした。"}]
execute unless entity @a[tag=target] run return 0
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy

execute at @s anchored eyes positioned ^ ^ ^0.01 run function te:game/class/11/phx_bond with storage temp: temp
scoreboard players set #bond_heal_percent temporary 40
scoreboard players set #bond_heal_count temporary 0

tag @e remove this
tag @s add this
tellraw @s [{"color":"gray","text":"["},{"color":"red","text":"Spirit Bond"},{"color":"gray","text":"]"}]
execute as @a[tag=target_1] run function te:game/class/11/bond_heal
execute as @a[tag=target_2] run function te:game/class/11/bond_heal
execute as @a[tag=target_3] run function te:game/class/11/bond_heal
execute as @a[tag=target_4] run function te:game/class/11/bond_heal

scoreboard players operation #bond_heal_count temporary *= #25 temporary
scoreboard players operation #bond_heal_count temporary /= #100 temporary
scoreboard players operation @s heal += #bond_heal_count temporary
execute store result storage temp: temp.result double 0.01 run scoreboard players get #bond_heal_count temporary
function te:game/class/11/result2 with storage temp: temp


scoreboard players set @s eps_start_count 0

execute at @s run playsound minecraft:entity.elder_guardian.death master @a ~ ~ ~ 1 2





tag @e remove target
tag @e remove target_1
tag @e remove target_2
tag @e remove target_3
tag @e remove target_4
tag @e remove this
