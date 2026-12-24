# ARROW からの攻撃を検知
tag @e remove arrow_victim
tag @s add arrow_victim
$execute as @a[scores={uid=$(amplifier)}] run tag @s add attacker
execute as @a[tag=arrow_victim] run tag @s add victim

# @sは矢の攻撃を受けた人
$scoreboard players operation @s last_attacked_uid = @a[scores={uid=$(amplifier)},limit=1] uid


# 矢で攻撃した人限定で実行できる
$execute as @a[scores={uid=$(amplifier)}] run scoreboard players operation @s charge += @s bow_eph

$execute as @a[scores={uid=$(amplifier)}] if score @s class_id matches 4 if score @s skill_ct matches 1.. run scoreboard players add @s heal 100

$execute as @a[scores={uid=$(amplifier)}] run scoreboard players add @s eps_start_count 1

$execute as @a[scores={uid=$(amplifier)}] if score @s class_id matches 3 run scoreboard players add @s passive2_count 1

$execute as @a[scores={uid=$(amplifier)}] if score @s class_id matches 7 run scoreboard players add @s passive_count 1

$execute as @a[scores={uid=$(amplifier)}] if score @s class_id matches 8 run scoreboard players add @s passive_count 1

$execute as @a[scores={uid=$(amplifier)}] if score @s class_id matches 15 run scoreboard players add @s passive_count 1
$execute as @a[scores={uid=$(amplifier)}] if score @s class_id matches 15 if score @s passive_count matches 6.. as @a[tag=arrow_victim] run effect give @s weakness 5 0 true

$execute as @a[scores={uid=$(amplifier)}] if score @s class_id matches 18 run function te:game/class/18/pin_arrow


execute as @a[tag=attacker] if score @s class_id matches 19 if score @s skill_ct matches 1.. as @a[tag=victim] run function te:game/class/19/skill_dmg
execute as @a[tag=attacker] at @s unless score @s passive_ct matches 1.. as @a[tag=victim,distance=..25] if score @s class_id matches 19 run function te:game/class/19/passive1


# 弓のダメージ量取得
tag @s add damagedealt.bow
function te:settings/damage_dealt/_


execute if score @s class_id matches 5 run function te:game/class/5/passive2

execute if score @s class_id matches 13 if score @s passive2_ct matches ..0 run scoreboard players add @s passive2_count 1

execute if score @s class_id matches 2 if score @s passive2_ct matches ..0 run function te:game/class/2/passive2
execute if score @s class_id matches 2 run scoreboard players add @s passive_count 1
execute if score @s class_id matches 2 run scoreboard players add @s charge 2


# hero of the villageを受けた、つまり火の矢だった場合
execute as @s if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:hero_of_the_village":{}}}} run tag @s add hit_by_flame_arrow
execute as @s[tag=hit_by_flame_arrow] run effect clear @s hero_of_the_village
$execute as @s[tag=hit_by_flame_arrow] run scoreboard players operation @s last_fire_attacked_uid = @a[scores={uid=$(amplifier)},limit=1] uid
$execute as @s[tag=hit_by_flame_arrow] as @a[scores={uid=$(amplifier)},limit=1] if score @s class_id matches 14 if score @s passive2_count matches 8.. run function te:game/class/14/melting_core_bow
$execute as @a[scores={uid=$(amplifier)}] if score @s class_id matches 14 run scoreboard players add @s passive2_count 2

tag @s remove hit_by_flame_arrow
tag @e remove arrow_victim
tag @e remove victim
tag @e remove attacker
