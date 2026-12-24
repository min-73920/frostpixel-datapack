# プレイヤーからの攻撃で実行される melee + bow
advancement revoke @s only te:damage_taken_m_b
execute if score @s class_id matches 4 if predicate {condition:"minecraft:random_chance",chance:0.2} if score @s passive_ct matches ..0 run function te:game/class/4/passive1

execute if score @s class_id matches 7 run scoreboard players add @s charge 2
execute if score @s class_id matches 7 run scoreboard players set @s passive_count 0
execute if score @s class_id matches 12 if score @s passive_count matches 1.. run function te:game/class/12/bucket_barrier
execute if score @s class_id matches 12 if score @s hp matches ..24 if score @s passive_ct matches ..0 run function te:game/class/12/passive1
execute if score @s class_id matches 15 run scoreboard players add @s passive2_count 1
execute if score @s class_id matches 17 run scoreboard players add @s passive2_count 1


