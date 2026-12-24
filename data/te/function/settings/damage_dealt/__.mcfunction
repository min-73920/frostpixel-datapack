# スキルダメージ限定
# @s = 攻撃された人, last_attacked_uid = 最後に攻撃した人のuid
execute if entity @s[tag=damagedealt.melee] run return 0
execute if entity @s[tag=damagedealt.bow] run return 0



data remove storage temp: temp
execute unless score @s _damage matches 1.. run return 0
execute store result storage temp: temp.damage int 1 run scoreboard players get @s _damage
execute store result storage temp: temp.uid int 1 run scoreboard players get @s last_attacked_uid
function te:settings/damage_dealt/__2 with storage temp: temp
