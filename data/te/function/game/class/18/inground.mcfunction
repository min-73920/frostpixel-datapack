execute if entity @s[tag=used] run return 0
tag @e remove arrow_owner
$execute as @a[scores={uid=$(uid)}] run tag @s add arrow_owner
#execute as @e[tag=arrow_owner] run say arrow_owner
#say arrow

# --------------------------------------------------
# ここからグラップリング処理（1ファイル完結）
# --------------------------------------------------

# 1) 矢の座標を temporary に保存（1000倍）
execute store result score #tmp_ax temporary run data get entity @s Pos[0] 1000
execute store result score #tmp_ay temporary run data get entity @s Pos[1] 1000
execute store result score #tmp_az temporary run data get entity @s Pos[2] 1000

# 2) 最寄りの射手プレイヤーを対象に、プレイヤー座標を取得して一時領域にコピー
# X

execute as @a[tag=arrow_owner,sort=nearest,limit=1] at @s run scoreboard players operation #tmp_px temporary = @s class_temporary_0
# Y
execute at @s store result score @s class_temporary_1 run data get entity @s Pos[1] 1000
execute as @a[tag=arrow_owner,sort=nearest,limit=1] at @s run scoreboard players operation #tmp_py temporary = @s class_temporary_1
scoreboard players set #3500 temporary 3500
scoreboard players set #16 temporary 16
execute as @a[tag=arrow_owner,sort=nearest,limit=1] at @s run scoreboard players operation #tmp_py temporary -= #3500 temporary
# Z
execute as @a[tag=arrow_owner,sort=nearest,limit=1] at @s run scoreboard players operation #tmp_pz temporary = @s class_temporary_2

# 3) 差分 (arrow - player) を計算（temporary スコアへ）
scoreboard players operation #tmp_dx temporary = #tmp_ax temporary
scoreboard players operation #tmp_dx temporary -= #tmp_px temporary

scoreboard players operation #tmp_dy temporary = #tmp_ay temporary
scoreboard players operation #tmp_dy temporary -= #tmp_py temporary

scoreboard players operation #tmp_dz temporary = #tmp_az temporary
scoreboard players operation #tmp_dz temporary -= #tmp_pz temporary

# 4) 調整用定数（必要なら調整）
scoreboard players set #tmp_div temporary 18

# 5) player_motion 用にスケール変換（差分を除算）
scoreboard players operation #tmp_dx temporary *= #tmp_div temporary
scoreboard players operation #tmp_dy temporary *= #tmp_div temporary
scoreboard players operation #tmp_dz temporary *= #tmp_div temporary

scoreboard players operation #tmp_dx temporary /= #12 temporary
scoreboard players operation #tmp_dy temporary /= #12 temporary
scoreboard players operation #tmp_dz temporary /= #12 temporary


# 6) $x/$y/$z に代入（player_motion API の仕様に合わせる）
scoreboard players operation $x player_motion.api.launch = #tmp_dx temporary
scoreboard players operation $y player_motion.api.launch = #tmp_dy temporary
scoreboard players operation $z player_motion.api.launch = #tmp_dz temporary


# 7) 実際に発射（最寄りの arrow_owner プレイヤーを実行主体にして呼ぶ）
execute as @a[tag=arrow_owner,sort=nearest,limit=1] run function player_motion:api/launch_xyz

execute as @a[tag=arrow_owner,sort=nearest,limit=1] run attribute @s fall_damage_multiplier base set 0
execute as @a[tag=arrow_owner,sort=nearest,limit=1] run scoreboard players set @s passive_count 2

# 後処理
tag @e remove arrow_owner
tag @s add used
kill @s
