########################################
# 初期ダメージ
########################################

scoreboard players operation #final temporary = #base temporary


########################################
# 距離減衰
########################################

execute if entity @a[tag=attacker,distance=2..] run scoreboard players operation #final temporary -= #100 temporary
execute if entity @a[tag=attacker,distance=4..] run scoreboard players operation #final temporary -= #100 temporary


########################################
# 最低保証 3ダメ
########################################

execute if score #final temporary matches ..300 run scoreboard players set #final temporary 300


########################################
# 直撃補正（1m以内 → 1.5倍）
########################################

execute if entity @a[tag=attacker,distance=..1] run scoreboard players operation #final temporary *= #3 temporary
execute if entity @a[tag=attacker,distance=..1] run scoreboard players operation #final temporary /= #2 temporary


########################################
# ダメージ適用
########################################

scoreboard players operation @s _damage += #final temporary

execute store result storage temp: temp.damage double 0.01 run scoreboard players get #final temporary
function te:game/class/6/leap_damage_tellraw with storage temp: temp

########################################
# 最大ダメージ更新（反動用）
########################################

execute if score #final temporary > #max_damage temporary run scoreboard players operation #max_damage temporary = #final temporary
