# 矢から受けた時限定で実行される
#advancement revoke @s only te:take_arrow_damage
#data remove storage temp: temp
#execute store result storage temp: temp.uid int 1 on attacker run scoreboard players get @s arrow_owner_uid
#execute store result score @s last_attacked_uid on attacker run scoreboard players get @s arrow_owner_uid
#function te:game/arrow/get_owner_energy with storage temp: temp

#execute on attacker run say ataeta
#say t ake
