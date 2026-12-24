##### @s の HP を取得 #####
execute store result score #hp temporary run data get entity @s Health 1

##### 最小HPを更新した時、 uid も保存 #####
execute if score #hp temporary < #min_hp temporary run scoreboard players operation #min_uid temporary = @s uid
##### 今回の HP が小さいか判定 #####
execute if score #hp temporary < #min_hp temporary run scoreboard players operation #min_hp temporary = #hp temporary

