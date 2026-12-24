# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if entity @s[tag=!dragon_skill] run return 0
tag @s remove dragon_skill
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s eps_start_count 0
scoreboard players set @s skill_ct 51

# scorching breathのsoundに使う 全くpassive2ではない
scoreboard players set @s passive2_count 0

# 火球が当たった回数をカウントする 全くpassive3ではない
scoreboard players set @s passive3_count 0
