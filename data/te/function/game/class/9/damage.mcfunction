# @s= skull, pos=skull, attacker=owner, victim=victim
# tagつける
tag @a remove attacker
tag @a remove victim
$execute as @a[scores={uid=$(uid)}] run tag @s add attacker

$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~0.3 ~0 if entity @e[distance=..0.5,tag=this] run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~1 ~0 if entity @e[distance=..0.5,tag=this] run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~1.5 ~0 if entity @e[distance=..0.5,tag=this] run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~0.5 ~0 if entity @e[distance=..0.5,tag=this] run tag @s add victim



execute unless entity @a[tag=victim] run return 0

tag @e remove this
tag @s add this
execute as @a[tag=victim] run function te:game/check_multiple

# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 25
# fire
execute if entity @s[tag=blazing] as @a[tag=victim] run scoreboard players add @s add_fire 40
execute if entity @s[tag=blazing] as @a[tag=victim] run item modify entity @s saddle te:add_fire
scoreboard players operation @a[tag=victim] last_fire_attacked_uid = @a[tag=attacker,limit=1] uid


# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

scoreboard players set #temp temporary 0
execute store result score #temp temporary if entity @e[tag=victim]
scoreboard players operation @a[tag=attacker] passive3_count += #temp temporary

$execute as @a[tag=attacker] at @s run playsound block.note_block.pling master @s ~ ~ ~ 1 $(sound_pitch)


# 演出
tag @a remove attacker
tag @a remove victim
tag @e remove this
