data remove storage temp: temp
execute if entity @s[tag=random_class] store result score @s class_id run random value 1..20
execute if entity @s[tag=random_class] run tellraw @s {"color":"green","text":"ランダムなクラスが選ばれました。"}

function te:game/class/get_class_id
function te:game/class/get_class_name
function te:game/class/item_reset2 with storage temp: temp