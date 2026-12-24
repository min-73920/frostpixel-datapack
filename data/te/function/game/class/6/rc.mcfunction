# ===============================
# RC 実行
# ===============================

data remove storage temp: temp
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
function te:game/class/6/dist_entity with storage temp: temp



execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy


scoreboard players set @s passive2_count 0
scoreboard players set @s passive2_ct 61
scoreboard players set @s skill_ct 20


# ===============================
# 定数（temporary）
# ===============================

scoreboard players set #minus temporary -1
scoreboard players set #zero temporary 0

scoreboard players set #pitch_base temporary -45
scoreboard players set #mul temporary 2
scoreboard players set #div temporary 5


# ===============================
# 固定 strength 値
# ===============================

scoreboard players set #strength_fixed temporary 25000
scoreboard players set #strength_vertical temporary 13000

scoreboard players set #weaken_coef temporary 130

# ===============================
# 例外判定（スニーク＋pitch=90）
# ===============================

tag @s remove rc_vertical
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_sneaking:1b}}} if score @s rotation1 matches 90 run tag @s add rc_vertical


# ===============================
# pitch 取得（正面以上は -1 扱い）
# ===============================

scoreboard players operation #pitch temporary = @s rotation1
execute unless entity @s[tag=rc_vertical] if score #pitch temporary >= #zero temporary run scoreboard players set #pitch temporary -5


# ===============================
# pitch を -45 に寄せる補正（通常時のみ）
# ===============================

execute unless entity @s[tag=rc_vertical] run scoreboard players operation #delta temporary = #pitch_base temporary
execute unless entity @s[tag=rc_vertical] run scoreboard players operation #delta temporary -= #pitch temporary
execute unless entity @s[tag=rc_vertical] run scoreboard players operation #delta temporary *= #mul temporary
execute unless entity @s[tag=rc_vertical] run scoreboard players operation #delta temporary /= #div temporary
execute unless entity @s[tag=rc_vertical] run scoreboard players operation #pitch temporary += #delta temporary


# ===============================
# 例外：真上ジャンプ
# ===============================

execute if entity @s[tag=rc_vertical] run scoreboard players set #pitch temporary -90


# ===============================
# strength 設定（通常固定・例外のみ上書き）
# ===============================
# ===============================
# rotation1 が 1以上のとき strength を弱める
# ===============================

# 基本 strength を固定値でセット
scoreboard players operation #strength temporary = #strength_fixed temporary

# rotation1 >= 1 の場合のみ減衰
execute if score @s rotation1 matches 1.. run scoreboard players operation #weaken temporary = @s rotation1
execute if score @s rotation1 matches 1.. run scoreboard players operation #weaken temporary *= #weaken_coef temporary
execute if score @s rotation1 matches 1.. run scoreboard players operation #strength_fixed temporary -= #weaken temporary


scoreboard players operation $strength player_motion.api.launch = #strength_fixed temporary
# 最低値
execute if score @s rotation1 matches 40.. run scoreboard players set $strength player_motion.api.launch 19800

execute if entity @s[tag=rc_vertical] run scoreboard players operation $strength player_motion.api.launch = #strength_vertical temporary
#tellraw @p {"score":{"name":"$strength","objective":"player_motion.api.launch"}}


# ===============================
# storage → 発射
# ===============================

data remove storage leap: leap
execute store result storage leap: leap.pitch int 1 run scoreboard players get #pitch temporary

function te:game/class/6/leap with storage leap: leap


# ===============================
# 後処理・演出
# ===============================

tag @s remove rc_vertical

effect give @s regeneration 5 1 true
execute as @s at @s run playsound entity.spider.ambient master @s ~ ~ ~ 1 1
scoreboard players set @s eps_start_count 0