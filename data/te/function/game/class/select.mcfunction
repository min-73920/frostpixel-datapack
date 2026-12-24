$tellraw @s {"color":"green","italic":false,"text":"$(class) を選択しました。"}
$scoreboard players set @s class_id $(id)
clear @s
tag @s remove random_class
function te:game/default_item
$function te:game/class/$(id)/set with storage temp: temp





#function te:game/class/item_reset クラス追加した場合ここの数字も変える classの数