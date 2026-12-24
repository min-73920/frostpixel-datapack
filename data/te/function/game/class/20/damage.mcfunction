# @s= skull, pos=skull, attacker=owner, victim=victim
# tagつける
tag @a remove attacker
tag @a remove victim
$execute as @a[scores={uid=$(uid)}] run tag @s add attacker
$execute at @s positioned ~ ~0.0 ~ as @a[team=!$(team),distance=..1,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~1.0 ~ as @a[team=!$(team),distance=..1,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~-0.3 ~ as @a[team=!$(team),distance=..1,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~1.5 ~ as @a[team=!$(team),distance=..1,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~-.5 ~ as @a[team=!$(team),distance=..1,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~-1 ~ as @a[team=!$(team),distance=..1,gamemode=survival] run tag @s add victim
#$execute at @s positioned ~ ~-1.5 ~ as @a[team=!$(team),distance=..1,gamemode=survival] run tag @s add victim

# 複数ヒットを防ぐ
execute as @a[tag=victim] run function te:game/check_multiple

# ダメージ
execute as @a[tag=victim] run function te:game/class/20/damage2


tag @a remove attacker
tag @a remove victim

