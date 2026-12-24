
# ct中の場合チャージがあっても飛ばす
execute if score @s charge >= @s max_rc_energy if score @s skill_ct matches 1.. run tellraw @s [{"bold":false,"color":"red","italic":false,"text":"クールタイム中です。"}]
execute if score @s charge >= @s max_rc_energy if score @s skill_ct matches 1.. run return 0

# チャージがある場合
execute if score @s charge >= @s max_rc_energy if score @s class_id matches 4 run tag @s add hunter_skill
execute if score @s charge >= @s max_rc_energy run function te:game/class/get_class_id
execute if score @s charge >= @s max_rc_energy run function te:game/class/rc2 with storage temp: temp

execute if score @s class_id matches 9 run tag @s add dragon_skill2
execute if score @s class_id matches 9 run function te:game/class/get_class_id
execute if score @s class_id matches 9 run function te:game/class/get_team
execute if score @s class_id matches 9 run function te:game/class/9/lc with storage temp: temp

execute if score @s class_id matches 11 run tag @s add phx_skill2
execute if score @s class_id matches 11 run function te:game/class/get_class_id
execute if score @s class_id matches 11 run function te:game/class/get_team
execute if score @s class_id matches 11 run function te:game/class/11/lc with storage temp: temp

execute if score @s class_id matches 18 run tag @s add ren_skill2
execute if score @s class_id matches 18 run function te:game/class/18/lc with storage temp: temp
execute if score @s class_id matches 20 run function te:game/class/20/lc with storage temp: temp
execute if score @s class_id matches 21 run function te:game/class/21/lc with storage temp: temp
