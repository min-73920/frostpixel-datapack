# @s= skull, pos=skull, attacker=owner, victim=victim
# tagつける
tag @a remove attacker
tag @a remove victim
$execute as @a[scores={uid=$(uid)}] run tag @s add attacker
$execute at @s positioned ~ ~0.0 ~ as @a[team=!$(team),distance=..4,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~1.0 ~ as @a[team=!$(team),distance=..4,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~-0.3 ~ as @a[team=!$(team),distance=..4,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~1.3 ~ as @a[team=!$(team),distance=..4,gamemode=survival] run tag @s add victim

# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 300
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

# 演出
# 地形破壊だけの爆発 ダメージなし kbなし 音なし

execute as @a[tag=victim] run tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に"},{"color":"green","italic":false,"text":"3.0"},{"color":"gray","italic":false,"text":"ダメージ与えました。"}]

execute at @s run particle flame ~ ~ ~ 0 0 0 1 100

tag @a remove attacker
tag @a remove victim
kill @s

tag @s add used