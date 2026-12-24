data remove storage wer: wer
scoreboard players set #temp_wer temporary 0
execute if score @s wer_skill_hit_enemy_uid_1 matches 1.. run scoreboard players add #temp_wer temporary 1
execute if score @s wer_skill_hit_enemy_uid_2 matches 1.. run scoreboard players add #temp_wer temporary 1
execute if score @s wer_skill_hit_enemy_uid_3 matches 1.. run scoreboard players add #temp_wer temporary 1
execute store result storage wer: wer.hit_count int 1 run scoreboard players get #temp_wer temporary

scoreboard players set #temp_wer_damage temporary 100
execute if score @s wer_skill_hit_enemy_uid_1 matches 1.. run scoreboard players set #temp_wer_damage temporary 167
execute if score @s wer_skill_hit_enemy_uid_2 matches 1.. run scoreboard players set #temp_wer_damage temporary 334
execute if score @s wer_skill_hit_enemy_uid_3 matches 1.. run scoreboard players set #temp_wer_damage temporary 500

tag @a remove attacker
tag @a remove victim
tag @s add attacker

$execute at @s as @a[team=!$(team),distance=..5] run tag @s add victim
$execute at @s positioned ~ ~1.0 ~ as @a[team=!$(team),distance=..5] run tag @s add victim
$execute at @s positioned ~ ~2.0 ~ as @a[team=!$(team),distance=..5] run tag @s add victim


execute as @a[tag=victim] run scoreboard players operation @s _damage += #temp_wer_damage temporary
scoreboard players set #temp_wer_count temporary 0
execute store result score #temp_wer_count temporary if entity @a[tag=victim]
execute store result storage wer: wer.burst_damage_hit int 1 run scoreboard players get #temp_wer_count temporary

data modify storage wer: wer.burst_damage set value 0
execute if score #temp_wer_count temporary matches 1.. store result storage wer: wer.burst_damage double 0.01 run scoreboard players get #temp_wer_damage temporary

scoreboard players set #temp_wer_food temporary 5
scoreboard players operation #temp_wer_food temporary *= #temp_wer_count temporary
execute as @a[tag=victim] run scoreboard players operation @s add_food += #temp_wer_food temporary
execute as @a[tag=victim] if score @s add_food matches 1.. run item modify entity @s saddle te:add_exhaustion
execute store result storage wer: wer.food double 0.1 run scoreboard players get #temp_wer_food temporary

# heal
# 与えた近接ダメージ量 
scoreboard players set #temp_wer_heal temporary 0
scoreboard players operation #temp_wer_heal temporary = @s wer_damage_dealt
# スキルのダメージ量*スキルヒット数で与えた総量を計算
scoreboard players set #temp_wer_damage_total temporary 0
scoreboard players operation #temp_wer_damage_total temporary = #temp_wer_damage temporary
scoreboard players operation #temp_wer_damage_total temporary *= #temp_wer_count temporary
# 追加
scoreboard players operation #temp_wer_heal temporary += #temp_wer_damage_total temporary
# 与えた近接+ダメージ量/25
scoreboard players operation #temp_wer_heal temporary *= #25 temporary
scoreboard players operation #temp_wer_heal temporary /= #100 temporary
# 10hp以上の場合10にする
execute if score #temp_wer_heal temporary matches 1000.. run scoreboard players set #temp_wer_heal temporary 1000
scoreboard players operation @s heal += #temp_wer_heal temporary

execute store result storage wer: wer.damage_dealt double 0.01 run scoreboard players get @s wer_damage_dealt
execute store result storage wer: wer.burst_damage_total double 0.01 run scoreboard players get #temp_wer_damage_total temporary
execute store result storage wer: wer.heal double 0.01 run scoreboard players get #temp_wer_heal temporary


function te:game/class/7/skill_result with storage wer: wer

# 演出
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["wer_main","killat0"]}

execute at @s run summon minecraft:block_display ~3.5 ~ ~ {Tags:["1","killat0","wer_"]}
execute at @s run summon minecraft:block_display ~1.75 ~ ~3.031 {Tags:["2","killat0","wer_"]}
execute at @s run summon minecraft:block_display ~-1.75 ~ ~3.031 {Tags:["3","killat0","wer_"]}
execute at @s run summon minecraft:block_display ~-3.5 ~ ~ {Tags:["4","killat0","wer_"]}
execute at @s run summon minecraft:block_display ~-1.75 ~ ~-3.031 {Tags:["5","killat0","wer_"]}
execute at @s run summon minecraft:block_display ~1.75 ~ ~-3.031 {Tags:["6","killat0","wer_"]}
execute as @e[tag=wer_main] at @s facing entity @e[tag=wer_,tag=1] eyes rotated ~ 0 run function te:game/class/7/particle
execute as @e[tag=wer_main] at @s facing entity @e[tag=wer_,tag=2] eyes rotated ~ 0 run function te:game/class/7/particle
execute as @e[tag=wer_main] at @s facing entity @e[tag=wer_,tag=3] eyes rotated ~ 0 run function te:game/class/7/particle
execute as @e[tag=wer_main] at @s facing entity @e[tag=wer_,tag=4] eyes rotated ~ 0 run function te:game/class/7/particle
execute as @e[tag=wer_main] at @s facing entity @e[tag=wer_,tag=5] eyes rotated ~ 0 run function te:game/class/7/particle
execute as @e[tag=wer_main] at @s facing entity @e[tag=wer_,tag=6] eyes rotated ~ 0 run function te:game/class/7/particle

kill @e[tag=wer_]
kill @e[tag=wer_main]












tag @a remove attacker
tag @a remove victim