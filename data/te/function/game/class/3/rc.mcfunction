# RC ただ実行するだけ
# 条件
$execute at @s unless entity @a[team=!$(team),distance=..5,gamemode=survival] run tellraw @s [{"bold":false,"color":"red","italic":false,"text":"対象が見つかりませんでした。"}]
$execute at @s unless entity @a[team=!$(team),distance=..5,gamemode=survival] run return 0

# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s skill_ct 0

# tagつける
tag @a remove attacker
tag @a remove victim
tag @s add attacker
$execute at @s as @a[team=!$(team),distance=..5,gamemode=survival] run tag @s add victim
# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 500
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid
# 演出
execute as @e[tag=victim] at @s run function te:game/class/3/skill_particle

execute at @s run playsound entity.enderman.death master @a ~ ~ ~ 1 0
tag @a remove attacker
tag @a remove victim