clear @s
function te:game/default_item
$function te:game/class/$(id)/set with storage temp: temp
#$tellraw @a [{"color":"white","text":"<"},{"selector":"@s"},{"color":"white","text":">"}," ",{"color":"green","italic":false,"text":"$(class) を選択しました。"}]
