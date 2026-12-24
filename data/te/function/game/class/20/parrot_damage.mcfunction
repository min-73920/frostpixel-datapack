# tagつける
tag @a remove attacker
tag @a remove victim
tag @s add attacker
$execute at @s as @a[scores={uid=$(target_uid)},limit=1] run tag @s add victim
# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 100
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid
# 演出
execute as @e[tag=victim] at @s run particle poof ~ ~ ~ 0 0 0 1 10
execute at @s run playsound entity.generic.explode master @a ~ ~ ~ 1 0
tag @a remove attacker
tag @a remove victim
tag @s add used
kill @s