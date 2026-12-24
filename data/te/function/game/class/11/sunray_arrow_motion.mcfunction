
data remove storage temp: temp

# --- 1tick分の速度変化を計算 ---

# X軸の空気抵抗 (Motion * 0.99)
scoreboard players operation @s phx_arrow_motion0 *= #99 temporary
scoreboard players operation @s phx_arrow_motion0 /= #100 temporary

# Z軸の空気抵抗 (Motion * 0.99)
scoreboard players operation @s phx_arrow_motion2 *= #99 temporary
scoreboard players operation @s phx_arrow_motion2 /= #100 temporary

# Y軸の空気抵抗と重力
# 1. まず空気抵抗を適用 (Motion_Y * 0.99)
scoreboard players operation @s phx_arrow_motion1 *= #99 temporary
scoreboard players operation @s phx_arrow_motion1 /= #100 temporary
# 2. 次に重力を適用 (-0.05ブロック/tick = -50スコア)
scoreboard players remove @s phx_arrow_motion1 50


# --- 計算したスコアをStorageに代入 (ここから元のコード) ---

data remove storage temp: temp

execute store result storage temp: temp.0 double 0.001 run scoreboard players get @s phx_arrow_motion0
execute store result storage temp: temp.1 double 0.001 run scoreboard players get @s phx_arrow_motion1
execute store result storage temp: temp.2 double 0.001 run scoreboard players get @s phx_arrow_motion2

function te:game/class/11/sunray_arrow_motion2 with storage temp: temp
