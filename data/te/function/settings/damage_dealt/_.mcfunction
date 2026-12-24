# @s = 攻撃された人, last_attacked_uid = 最後に攻撃した人のuid

# 減ったHPを求める その分を最後に攻撃した人のダメージ量とする もっと正確に作れるけど大変かなって
scoreboard players set #temp_hp temporary 0

scoreboard players operation #temp_hp temporary = @s now_hp
scoreboard players operation #temp_hp temporary -= @s prev_hp
execute if score #temp_hp temporary matches ..-1 run scoreboard players operation #temp_hp temporary *= #-1 temporary

execute store result storage temp: temp.uid int 1 run scoreboard players get @s last_attacked_uid
function te:settings/damage_dealt/_2 with storage temp: temp


tag @s remove damagedealt.melee
tag @s remove damagedealt.bow
