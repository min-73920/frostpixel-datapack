# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy

# 効果
effect give @s speed 6 1 true

scoreboard players set @s skill_ct 121

scoreboard players reset @s wer_skill_hit_enemy_uid_1
scoreboard players reset @s wer_skill_hit_enemy_uid_2
scoreboard players reset @s wer_skill_hit_enemy_uid_3

scoreboard players reset @s wer_damage_dealt

# 演出
execute at @s run playsound entity.arrow.hit_player master @a ~ ~ ~ 1 1
execute at @s run particle lava ~ ~1 ~ 0 0 0 0 30 normal

