
tag @s add hit
tag @s remove now_hit
tag @s remove victim
tag @s add victim
$execute as @a[scores={uid=$(uid)}] run tag @s add attacker

execute as @a[tag=victim] run function te:game/check_multiple

# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 700
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid









tag @s remove victim
