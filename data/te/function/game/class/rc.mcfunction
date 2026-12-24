advancement revoke @s only te:consume_item
advancement revoke @s only te:consume_item2
advancement revoke @s only te:consume_item3
advancement revoke @s only te:consume_item4

# rc

execute unless items entity @s weapon.mainhand diamond_shovel run tag @s add sword_blocking
execute unless items entity @s weapon.mainhand diamond_shovel run function te:game/sword_blocking/_



# ct中の場合チャージがあっても飛ばす
execute if score @s charge >= @s max_rc_energy if score @s skill_ct matches 1.. run tellraw @s [{"bold":false,"color":"red","italic":false,"text":"クールタイム中です。"}]
execute if score @s charge >= @s max_rc_energy if score @s skill_ct matches 1.. run return 0

execute if score @s charge >= @s max_rc_energy if score @s class_id matches 9 run tag @s add dragon_skill
execute if score @s charge >= @s max_rc_energy if score @s class_id matches 11 run tag @s add phx_skill
execute if score @s charge >= @s max_rc_energy if score @s class_id matches 18 run tag @s add ren_skill
execute if score @s charge >= @s max_rc_energy if score @s class_id matches 20 run tag @s add pir_skill
execute if score @s charge >= @s max_rc_energy if score @s class_id matches 21 run tag @s add goat_skill

# チャージがある場合
execute if score @s charge >= @s max_rc_energy run function te:game/class/get_class_id
execute if score @s charge >= @s max_rc_energy run function te:game/class/rc2 with storage temp: temp

