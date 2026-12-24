# @s= skull, pos=skull, attacker=owner, victim=victim
# tagつける
tag @a remove attacker
tag @a remove victim
execute on origin run tag @s add attacker
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~-0.3 ~0 if entity @e[distance=..2,tag=this,tag=!used] run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~0 ~0 if entity @e[distance=..2,tag=this,tag=!used] run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~1 ~0 if entity @e[distance=..2,tag=this,tag=!used] run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~1.3 ~0 if entity @e[distance=..2,tag=this,tag=!used] run tag @s add victim



# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 267
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

# 演出
# 地形破壊だけの爆発 ダメージなし kbなし 音なし
scoreboard players set #tnt_power temporary 15
execute at @s run function te:explode/summon

execute at @s run particle explosion ~ ~ ~ 0 0 0 0 5
execute at @s run playsound minecraft:entity.generic.explode master @a ~ ~ ~ 1 0

execute as @a[tag=victim] run tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に"},{"color":"green","italic":false,"text":"2.67"},{"color":"gray","italic":false,"text":"ダメージ与えました。"}]


tag @a remove attacker
tag @a remove victim
kill @s

tag @s add used