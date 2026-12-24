# @s= skull, pos=skull, attacker=owner, victim=victim
# tagつける
tag @a remove attacker
tag @a remove victim
$execute as @a[scores={uid=$(uid)}] run tag @s add attacker
$execute at @s positioned ~ ~0.0 ~ as @a[team=!$(team),distance=..3,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~1.0 ~ as @a[team=!$(team),distance=..3,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~-0.3 ~ as @a[team=!$(team),distance=..3,gamemode=survival] run tag @s add victim
$execute at @s positioned ~ ~1.3 ~ as @a[team=!$(team),distance=..3,gamemode=survival] run tag @s add victim

execute as @a[tag=victim] run function te:game/check_multiple

# ダメージ
execute as @a[tag=victim] run scoreboard players operation @s _damage += @n[tag=this] class_temporary_4

#tellraw @a {"score":{"name":"@n[tag=this]","objective":"class_temporary_4"}}

# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

execute as @a[tag=victim] at @s run playsound item.totem.use master @a ~ ~ ~ 1 0
execute as @a[tag=victim] at @s run particle lava ~ ~1 ~ 0 0 0 1 10
execute as @a[tag=victim] at @s run particle smoke ~ ~1 ~ 0 0 0 1 10
execute as @a[tag=victim] at @s run particle copper_fire_flame ~ ~1 ~ 0 0 0 1 5


# 演出
# 地形破壊だけの爆発 ダメージなし kbなし 音なし


execute store result storage temp: temp.dmg double 0.01 run scoreboard players get @e[tag=this,limit=1] class_temporary_4
execute as @a[tag=victim] run tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に"},{"color":"green","nbt":"temp.dmg","storage":"temp:"},{"color":"gray","italic":false,"text":"ダメージ与えました。"}]


tag @a remove attacker
tag @a remove victim

tag @s add used