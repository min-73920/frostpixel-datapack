# RC ただ実行するだけ
# 条件
# エネルギー消費
# 弓左クリックからしか受け付けない
execute if entity @s[tag=!hunter_skill] run return 0
tag @s remove hunter_skill
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy

execute at @s run playsound minecraft:entity.arrow.hit_player master @a ~ ~ ~ 1 1

scoreboard players set @s skill_ct 200

# eph start count を0にする
scoreboard players set @s eps_start_count 0