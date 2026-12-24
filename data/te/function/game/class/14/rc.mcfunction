# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy

scoreboard players set @s skill_ct 36

# 演出

scoreboard players set @s eps_start_count 0
