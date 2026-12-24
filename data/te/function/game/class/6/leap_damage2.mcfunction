########################################
# 事前処理
########################################

tag @s remove leap
$execute as @e[tag=spi_dist_target,scores={pet_owner_uid=$(uid)}] run tag @s add target

scoreboard players set #dist temporary 0
execute at @s facing entity @e[tag=target] feet run function te:game/class/6/leap_distance
kill @e[tag=target]


########################################
# ヒット対象収集
########################################

tag @a remove attacker
tag @a remove victim
tag @s add attacker

$execute at @s as @a[team=!$(team),distance=..4,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~1.0 ~ as @a[team=!$(team),distance=..4,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~2.0 ~ as @a[team=!$(team),distance=..4,gamemode=survival] run tag @s add victim


########################################
# 基本ダメージ計算
########################################

# base = 3ダメージ
scoreboard players set #base temporary 300

# 飛翔距離ボーナス（4mごと +1、最大+5）
scoreboard players operation #bonus temporary = #dist temporary
scoreboard players operation #bonus temporary /= #4 temporary
execute if score #bonus temporary matches 5.. run scoreboard players set #bonus temporary 5
scoreboard players operation #bonus temporary *= #100 temporary

# base += bonus
scoreboard players operation #base temporary += #bonus temporary

# 最大ダメージ初期化（反動用）
scoreboard players set #max_damage temporary 0


########################################
# 敵ごとのダメージ処理
########################################

execute as @a[tag=victim] at @s run function te:game/class/6/leap_damage_each


########################################
# 反動ダメージ（最大ダメージの50%）
########################################

scoreboard players operation #max_damage temporary /= #2 temporary
scoreboard players operation @s _damage += #max_damage temporary


########################################
# 追加効果
########################################

# 4ブロック以内の敵に鈍足I 4秒
execute as @a[tag=victim,distance=..4] run effect give @s slowness 4 0 true

# 自分に再生II 5秒
effect give @s regeneration 5 1 true

tellraw @s [{"color":"green","italic":false,"score":{"name":"#dist","objective":"temporary"}},"m 移動しました。"]

########################################
# 演出
########################################

# 地形破壊だけの爆発 ダメージなし kbなし 音なし
scoreboard players set #tnt_power temporary 25
execute at @s run function te:explode/summon



execute at @s run particle explosion ~ ~ ~ 0 0 0 0 5
execute at @s run playsound entity.generic.explode master @a ~ ~ ~ 1 0


########################################
# 後処理
########################################

tag @a remove attacker
tag @a remove victim
