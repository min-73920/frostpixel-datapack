advancement revoke @s only te:damage_taken
# 近接からダメージを受けた時のみ実行

scoreboard players set $strength player_motion.api.launch 280
execute rotated ~ -90 run function player_motion:api/launch_looking
attribute @s attack_knockback base reset


execute store result score @s last_attacked_uid on attacker run scoreboard players get @s uid
tag @s add damagedealt.melee
# melee EPH (on attacker)
# minecraftのバグの対策で、近接攻撃を10tick以内に同じ相手にした場合はキャンセル
execute as @a[tag=victim] run tag @s remove victim
execute as @a[tag=attacker] run tag @s remove attacker
tag @s add victim
execute on attacker run tag @s add attacker
execute as @a[tag=attacker] unless score @s melee_eph_ct matches 1.. run tag @s add get_charge
execute as @a[tag=attacker] if score @s melee_eph_ct matches 1.. unless score @s last_melee_hit_uid = @a[tag=victim,limit=1] uid run tag @s add get_charge
execute as @a[tag=attacker,tag=get_charge] run scoreboard players operation @s charge += @s melee_eph
execute as @a[tag=attacker,tag=get_charge] run scoreboard players operation @s last_melee_hit_uid = @a[tag=victim,limit=1] uid
execute as @a[tag=attacker,tag=get_charge] run scoreboard players add @s eps_start_count 1

execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 3 run scoreboard players add @s passive2_count 1
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 6 run scoreboard players add @s passive_count 1
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 6 if score @s passive2_ct matches 1.. run scoreboard players add @s passive2_count 1
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 7 run scoreboard players add @s passive_count 1


execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 7 if score @s skill_ct matches 1.. run function te:game/class/7/melee_hit

execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 8 run scoreboard players add @s passive_count 1
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 6 if score @s passive_count matches 4.. as @a[tag=victim] run function te:game/class/6/passive1
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 6 if score @s passive_count matches 4.. at @s run playsound minecraft:entity.spider.hurt master @a ~ ~ ~ 1 1
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 6 if score @s passive_count matches 4.. run scoreboard players reset @s passive_count

execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 9 if items entity @s weapon.mainhand golden_sword[enchantments={fire_aspect:1}] as @a[tag=victim] run scoreboard players operation @s last_fire_attacked_uid = @a[tag=attacker,limit=1] uid

execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 14 if score @s passive2_count matches 8.. as @a[tag=victim] run scoreboard players set @s add_fire 40
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 14 if score @s passive2_count matches 8.. as @a[tag=victim] run item modify entity @s saddle te:add_fire
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 14 if score @s passive2_count matches 8.. run effect give @s regeneration 5 0 true
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 14 if score @s passive2_count matches 8.. run scoreboard players set @s passive2_count 0
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 14 run scoreboard players add @s passive2_count 1

execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 15 run scoreboard players add @s passive_count 1
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 15 if score @s passive_count matches 6.. as @a[tag=victim] run effect give @s weakness 5 0 true

execute as @a[tag=attacker,tag=get_charge] as @a[tag=victim] if score @s class_id matches 13 if score @s passive2_ct matches ..0 run scoreboard players add @s passive2_count 1
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 18 if score @s passive_ct matches 220.. run function te:game/class/18/passive1

# hunter  get_chargeを忘れないように
execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 4 if score @s skill_ct matches 1.. run scoreboard players add @s heal 25

execute as @a[tag=attacker,tag=get_charge] if score @s class_id matches 19 if score @s skill_ct matches 1.. as @a[tag=victim] run function te:game/class/19/skill_dmg
execute as @a[tag=attacker,tag=get_charge] at @s unless score @s passive_ct matches 1.. as @a[tag=victim,distance=..25] if score @s class_id matches 19 run function te:game/class/19/passive1



execute as @a[tag=attacker] unless score @s melee_eph_ct matches 1.. run scoreboard players set @s melee_eph_ct 10
execute as @a[tag=victim] run tag @s remove victim
execute as @a[tag=attacker] run tag @s remove attacker
execute as @a[tag=get_charge] run tag @s remove get_charge


execute if score @s class_id matches 2 run scoreboard players add @s passive_count 1
execute if score @s class_id matches 2 run scoreboard players add @s charge 1
