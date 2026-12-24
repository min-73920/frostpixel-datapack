function te:game/class/get_class_name
tellraw @a [{"color":"white","text":"<"},{"selector":"@s"},{"color":"white","text":">"}," ",{color:green,"nbt":"temp.class","storage":"temp:"},{"color":"gray","italic":false,"text":"を選択しました。"}]
